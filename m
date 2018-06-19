From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatemixer: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 15:42:25 +0000
Message-ID: <42244.c398446154@nixpkgs.nixlore.dev>
In-Reply-To: <42244@nixpkgs.nixlore.dev>
References: <42244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42244#issuecomment-398446154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42244&attempt_id=df9b7448-6bf2-4172-938e-b87d8a342858)

Attempted: mate.libmatemixer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1
shrinking /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-alsa.so
shrinking /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1/lib/libmatemixer.so.0.0.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1/lib
patching script interpreter paths in /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1
checking for references to /build in /nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1...
/nix/store/k6mixwacqngidwh7j33hvw8c6f9s77l5-libmatemixer-1.20.1
```
