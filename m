From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 20:23:09 +0000
Message-ID: <35557.c373161888@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-373161888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=ee3b10e3-32f1-4149-aeab-ab85cef5e72d)

Attempted: flexget

Partial log (click to expand)
```
/tmp/nix-build-FlexGet-2.13.5.drv-0/FlexGet-2.13.5
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5/lib  /nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5/bin 
patching script interpreter paths in /nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5
checking for references to /tmp/nix-build-FlexGet-2.13.5.drv-0 in /nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5...
wrapping `/nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5/bin/flexget'...
wrapping `/nix/store/ngnxw17mwmfrysq496kk30nr2vb74wny-FlexGet-2.13.5/bin/flexget-headless'...
```
