From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: disable parallel build
Date: Thu, 05 Apr 2018 12:33:15 +0000
Message-ID: <38462.c378920102@nixpkgs.nixlore.dev>
In-Reply-To: <38462@nixpkgs.nixlore.dev>
References: <38462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38462#issuecomment-378920102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38462&attempt_id=d2e740c5-2653-44c1-8f4d-fc58860ddb0d)

Attempted: tome4

Partial log (click to expand)
```
configuring
../src/luajit2/src/lj_arch.h:55:2: error: #error "No support for this architecture (yet)"
 #error "No support for this architecture (yet)"
  ^~~~~
../src/luajit2/src/lj_arch.h:272:2: error: #error "No target architecture defined"
 #error "No target architecture defined"
  ^~~~~
/build/t-engine4-src-1.5.5/build/te4core.lua:214: Unsupported target architecture, use architecture agnostic lua with --lua=default
builder for '/nix/store/2riz3qc1913gcyaspkz872l1ysgcagb4-tome4-1.5.5.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/2riz3qc1913gcyaspkz872l1ysgcagb4-tome4-1.5.5.drv' failed
```
