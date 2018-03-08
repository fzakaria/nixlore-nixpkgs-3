From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmc2 : init at 0.195
Date: Thu, 08 Mar 2018 22:19:59 +0000
Message-ID: <35057.c371644351@nixpkgs.nixlore.dev>
In-Reply-To: <35057@nixpkgs.nixlore.dev>
References: <35057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35057#issuecomment-371644351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35057&attempt_id=0332e4da-257a-4917-a64b-cab6b79443c0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195
shrinking /nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195/bin/qmc2-sdlmame
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195/bin 
patching script interpreter paths in /nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195
checking for references to /tmp/nix-build-qmc2-0.195.drv-0 in /nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195...
postPatchMkspecs
postPatchMkspecs
/nix/store/7jilbm0l68gsjffxyr1bsdpqm9yjf21j-qmc2-0.195
```
