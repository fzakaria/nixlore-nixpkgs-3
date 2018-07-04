From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.9 -> 1.10
Date: Wed, 04 Jul 2018 12:19:21 +0000
Message-ID: <42948.c402462367@nixpkgs.nixlore.dev>
In-Reply-To: <42948@nixpkgs.nixlore.dev>
References: <42948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42948#issuecomment-402462367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42948&attempt_id=219f1e3e-8b95-483f-84d9-3825bdb4a6ec)

Attempted: shared-mime-info

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10
shrinking /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10/bin/update-mime-database
gzipping man pages under /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10/bin
patching script interpreter paths in /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10
checking for references to /build in /nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10...
/nix/store/7nhv450qrixssjcvghxdnml38r29qj81-shared-mime-info-1.10
```
