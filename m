From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FMOD libraries source unavailable
Date: Sat, 03 Oct 2015 19:48:35 +0000
Message-ID: <10213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10213
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in nixpkgs/pkgs/development/libraries/fmod
```
nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'
```
output:
```
these derivations will be built:
  /nix/store/c5idl8j6xmsqdsdcsvin15v2m1asbckx-fmodapi44441linux.tar.gz.drv
  /nix/store/ki3s4civ7f3hy69nd7l651539vfpv2il-fmod-4.44.41.drv
building path(s) ‘/nix/store/s4xq3cvn3p8z803wammqk6ilwyxq74pf-fmodapi44441linux.tar.gz’

trying http://www.fmod.org/download/fmodex/api/Linux/fmodapi44441linux.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
           is unavailable.                      Dload  Upload   Total   Spent    Left  Speed
100  3317  100  3317    0     0   5707      0 --:--:-- --:--:-- --:--:--  8526
output path ‘/nix/store/s4xq3cvn3p8z803wammqk6ilwyxq74pf-fmodapi44441linux.tar.gz’ should have sha256 hash ‘0qjvbhx9g6ijv542n6w3ryv20f74p1qx6bbllda9hl14683z8r8p’, instead has ‘07jkf6m1yd6hzl5vci4nlxnbj9yl34yg86nb9954pghcd51c4nrb’
cannot build derivation ‘/nix/store/ki3s4civ7f3hy69nd7l651539vfpv2il-fmod-4.44.41.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ki3s4civ7f3hy69nd7l651539vfpv2il-fmod-4.44.41.drv’ failed
```
http://www.fmod.org/download/fmodex/api/Linux/fmodapi44441linux.tar.gz seems unavailable. I couldn't find another source.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10213
