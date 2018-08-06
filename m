From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crispy-doom: init at 5.2
Date: Mon, 06 Aug 2018 07:44:41 +0000
Message-ID: <44536.c410617870@nixpkgs.nixlore.dev>
In-Reply-To: <44536@nixpkgs.nixlore.dev>
References: <44536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44536#issuecomment-410617870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44536&attempt_id=de780b4d-b9de-4025-a5cb-6c8b5396d60f)

Attempted: crispyDoom

Partial log (click to expand)
```
make[1]: Leaving directory '/build/crispy-doom-crispy-doom-5.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2
shrinking /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2/bin/crispy-doom
shrinking /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2/bin/crispy-doom-setup
shrinking /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2/bin/crispy-server
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2/bin
patching script interpreter paths in /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2
checking for references to /build in /nix/store/cng32a3g1dazbjbndicprvlf678vfv29-crispy-doom-5.2...
```
