From: "Phlogistique" <Phlogistique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake docs not installed
Date: Tue, 03 May 2016 08:47:03 +0000
Message-ID: <15184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15184
X-GitHub-Login: Phlogistique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The help for CMake is not installed.
### Steps to reproduce

Any of these commands:

```
nix-shell --pure -p cmake --run "cmake --help-command-list"
nix-shell --pure -p cmake --run "cmake --help-policy-list" 
nix-shell --pure -p cmake --run "cmake --help-manual-list"
nix-shell --pure -p cmake --run "cmake --help-module-list"
nix-shell --pure -p cmake --run "cmake --help-property-list"
nix-shell --pure -p cmake --run "cmake --help-variable-list"
```

Expected: CMake prints a list of documented items
Observed: CMake prints nothing
## Technical details
- System: Debian GNU/Linux 8.4 (jessie)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.09pre82477.0d5ff13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15184
