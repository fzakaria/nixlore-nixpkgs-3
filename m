From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice fails with FontConfig error
Date: Thu, 03 Jan 2019 22:38:14 +0000
Message-ID: <53354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53354
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LibreOffice fails to start, providing the following error:

`Fontconfig warning: FcPattern object weight does not accept value [40 210)
Application Error`

### Steps to reproduce

Start libreoffice with `soffice`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03pre164715.201d739b0ff (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(swflint): `"nixpkgs-19.03pre158050.f319c7fc89c"`
 - channels(root): `"nix1709-17.09.3269.14f9ee66e63, nix1803-18.03.133389.b551f89e256, nix1809-18.09.1829.0396345b794, nixos-19.03pre164715.201d739b0ff, unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/home/swflint/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53354
