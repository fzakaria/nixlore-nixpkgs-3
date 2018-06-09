From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: fix src URL for debian gitlab move
Date: Sat, 09 Jun 2018 21:15:44 +0000
Message-ID: <41769.c395999446@nixpkgs.nixlore.dev>
In-Reply-To: <41769@nixpkgs.nixlore.dev>
References: <41769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41769#issuecomment-395999446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41769&attempt_id=db8be658-ba1c-4674-ae24-416eba5025f3)

Attempted: p7zip

Partial log (click to expand)
```
shrinking /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/lib/p7zip/7za
gzipping man pages under /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/lib  /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/bin
patching script interpreter paths in /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02
/nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/bin/7z: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/bin/7zr: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02/bin/7za: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02...
/nix/store/yn4xz56x77qi5abdyk9x2v54if0rjaw4-p7zip-16.02
```
