From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.10.0 -> 6.11.0
Date: Mon, 21 May 2018 03:08:14 +0000
Message-ID: <40860.c390541479@nixpkgs.nixlore.dev>
In-Reply-To: <40860@nixpkgs.nixlore.dev>
References: <40860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40860#issuecomment-390541479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40860&attempt_id=c6f9b7d2-e7c8-4ed2-8dd0-f15ba3bb5bd0)

Attempted: csound

Partial log (click to expand)
```
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/scsort
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/extract
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/cs
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/csb64enc
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/makecsd
shrinking /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin/scot
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/lib  /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0/bin
patching script interpreter paths in /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0
checking for references to /build in /nix/store/a8lvlqn930nsjmak9km1nj3xa51iclfy-csound-6.11.0...
```
