#include "BarPassElement.hpp"
#include <hyprland/src/render/OpenGL.hpp>
#include <hyprland/src/render/Renderer.hpp>
#include "barDeco.hpp"

using namespace Render::GL;

CBarPassElement::CBarPassElement(const CBarPassElement::SBarData& data_) : data(data_) {
    ;
}

std::vector<UP<IPassElement>> CBarPassElement::draw(Render::CRenderContext& ctx) {
    data.deco->renderPass(ctx, data.a, data.presentation);
    return {};
}

bool CBarPassElement::needsLiveBlur(Render::CRenderContext& ctx) {
    static auto PENABLEBLURGLOBAL = CConfigValue<Config::BOOL>("decoration:blur:enabled");

    CHyprColor  color = data.deco->m_bForcedBarColor.value_or(CHyprColor{static_cast<uint64_t>(g_pGlobalState->config.barColor->value())});
    color.a *= data.a;
    const bool SHOULDBLUR = g_pGlobalState->config.barBlur->value() && *PENABLEBLURGLOBAL && color.a < 1.F;

    return SHOULDBLUR;
}

std::optional<CBox> CBarPassElement::boundingBox(Render::CRenderContext& ctx) {
    return data.deco->assignedBoxGlobal(data.presentation.workspaceOffset).translate(data.presentation.floatingOffset).translate(-ctx.m_data.pMonitor->m_position).expand(10);
}

bool CBarPassElement::needsPrecomputeBlur(Render::CRenderContext& ctx) {
    return false;
}
