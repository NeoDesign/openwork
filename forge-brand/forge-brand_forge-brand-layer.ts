export const FORGE_BRAND_NAME = "NEOs Quantum Forge";

export const FORGE_SIDEBAR_MARK_PATH = "/forge-brand/forge-sidebar-mark.svg";

// Nutzt standardmäßig das nähere Porträt-Asset in apps/app/public/forge-brand/forge-portrait-close.png.
// Falls eine Cloud-/Org-Policy bereits ein eigenes brandLogoUrl setzt, hat dieses Vorrang.
export const FORGE_DEFAULT_PORTRAIT_URL = "/forge-brand/forge-portrait-close.png";

export function resolveForgeAppName(configuredName?: string | null): string {
  const trimmed = configuredName?.trim();
  return trimmed && trimmed.length > 0 ? trimmed : FORGE_BRAND_NAME;
}

export function resolveForgeLogoUrl(configuredLogoUrl?: string | null): string | undefined {
  const trimmed = configuredLogoUrl?.trim();
  if (trimmed && trimmed.length > 0) {
    return trimmed;
  }
  return FORGE_DEFAULT_PORTRAIT_URL;
}
