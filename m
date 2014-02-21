From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyLibs.bundler broken - don't know how to set dontPatchShebangs = 1;
Date: Fri, 21 Feb 2014 20:32:08 +0000
Message-ID: <1804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1804
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unsupported interpreter directive "/usr/bin/env <%= Bundler.settings[:shebang] || RbConfig::CONFIG['ruby_install_name'] %>" (set dontPatchShebangs=1 and handle shebang patching yourself)
builder for `/nix/store/qc54043cprayw7z88fbiajgfxkgfxm3l-ruby-bundler-1.3.5.drv' failed with exit code 1
cannot build derivation `/nix/store/1zmgwi9jsj997shi30lyphsnaxvb01wq-unit.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/hn9f5dn873xic2vliwasszy96m0cvij4-units.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/3njd97k92hj3jfy2p181jdcb4b6yrs73-etc.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/3cm40ygc6vl25a3psn26a426nqh4xxr4-nixos-14.02pre39623.3c871cc.drv': 1 dependencies couldn't be built
error: build of `/nix/store/3cm40ygc6vl25a3psn26a426nqh4xxr4-nixos-14.02pre39623.3c871cc.drv' failed
```
Must be something fairly recent...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1804
