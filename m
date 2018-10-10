From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] nixos/emby: use the dataDir option
Date: Wed, 10 Oct 2018 20:52:10 +0000
Message-ID: <48150.c428727416@nixpkgs.nixlore.dev>
In-Reply-To: <48150@nixpkgs.nixlore.dev>
References: <48150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48150#issuecomment-428727416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48150&attempt_id=9b3b0501-9951-434d-8b92-ea3cfab4f35f)

Attempted: emby

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znc3kg8brfwbwi2nwz8l1fzadl5b7isn-emby-3.5.3.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/znc3kg8brfwbwi2nwz8l1fzadl5b7isn-emby-3.5.3.0/bin
patching script interpreter paths in /nix/store/znc3kg8brfwbwi2nwz8l1fzadl5b7isn-emby-3.5.3.0
checking for references to /build in /nix/store/znc3kg8brfwbwi2nwz8l1fzadl5b7isn-emby-3.5.3.0...
/nix/store/znc3kg8brfwbwi2nwz8l1fzadl5b7isn-emby-3.5.3.0
```
