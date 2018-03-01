From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 19:29:25 +0000
Message-ID: <36167.c369703126@nixpkgs.nixlore.dev>
In-Reply-To: <36167@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#issuecomment-369703126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36167&attempt_id=a53b1046-803e-423e-af45-b0761fda2bd6)

Partial log (click to expand)
```
 #  define __STDC_CONSTANT_MACROS
 
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13
shrinking /nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13/bin/untrunc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13/bin 
patching script interpreter paths in /nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13
checking for references to /tmp/nix-build-untrunc-2018.01.13.drv-0 in /nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13...
/nix/store/aanxrfj71bg2dghijjnp3xgb5nw72bms-untrunc-2018.01.13
```
