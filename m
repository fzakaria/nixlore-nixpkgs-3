From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-windows-ai-studio.windows-ai-studio: 1.6.20 -> 1.6.24
Date: Thu, 26 Nov 2026 03:15:35 +0000
Message-ID: <593012.c7181544110@nixpkgs.nixlore.dev>
In-Reply-To: <593012@nixpkgs.nixlore.dev>
References: <593012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593012#issuecomment-7181544110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126031535.cBXAz4Meu6dPSJ6m3H9wu2IH9gh4M4I_tDVg86HomYY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593012`
Commit: [`a7b6ecbc43425e0697b8c4c7ef9e6829d1c5b056`](https://github.com/NixOS/nixpkgs/commit/a7b6ecbc43425e0697b8c4c7ef9e6829d1c5b056) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7b6ecbc43425e0697b8c4c7ef9e6829d1c5b056..pull/593012/head))
Merge: [`83e47eb3d2c8603457536f04254aa7a90c009710`](https://github.com/NixOS/nixpkgs/commit/83e47eb3d2c8603457536f04254aa7a90c009710)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45746608259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w528hf7d1hsggwrk4z7adlw15p7yasy0-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bf7qrmbziirxsvfa1awzrq582nr1jijb-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhz4vqz8cam0iq13qib4fa4x373rpsbr-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio
