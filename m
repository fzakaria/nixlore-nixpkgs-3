From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkvtoolnix: building does not find qt5
Date: Tue, 20 Sep 2016 17:43:04 +0000
Message-ID: <18796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18796
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Although the nix expression for `mkvtoolnix` has `qt5.qtbase` in `buildInputs`, qt5 is not being found when the package is built.

`mkvtoolnix` is built using the `drake` build tool.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  17.03pre91207.2b0eace (Gorilla)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "17.03pre91207.2b0eace"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18796
