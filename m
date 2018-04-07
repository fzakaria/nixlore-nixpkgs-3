From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: init at 0.3.0
Date: Sat, 07 Apr 2018 02:20:58 +0000
Message-ID: <38537.c379425498@nixpkgs.nixlore.dev>
In-Reply-To: <38537@nixpkgs.nixlore.dev>
References: <38537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38537#issuecomment-379425498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38537&attempt_id=1089c109-ccc4-440a-972c-8bf58f04492c)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0
shrinking /nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0/bin/nheko
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0/bin
patching script interpreter paths in /nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0
checking for references to /tmp/nix-build-nheko-0.3.0.drv-0 in /nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0...
postPatchMkspecs
/nix/store/yw6is6bjh0f4k1yc2xi5jirn9gvp210f-nheko-0.3.0
```
