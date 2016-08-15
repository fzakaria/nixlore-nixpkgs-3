From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMPlayer doesn't install: Unknown CMake command "check_include_files"
Date: Mon, 15 Aug 2016 16:03:19 +0000
Message-ID: <17760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17760
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install kmplayer fails with the following error:

```
CMake Error at CMakeLists.txt:61 (check_include_files):
  Unknown CMake command "check_include_files".
```
### Steps to reproduce

Run `nix-env -iA nixos.kde4.kmplayer`
## Technical details
- System: 16.09pre88185.52a875f (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre88185.52a875f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17760
