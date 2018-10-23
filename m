From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 11:23:53 +0000
Message-ID: <48829.c432207261@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432207261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48829&attempt_id=7f2ad756-8d01-40f5-b205-651edb7cb5f2)

Attempted: sway, sway-beta

Partial log (click to expand)
```
shrinking /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2/bin/swaymsg
shrinking /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2/bin/swaybg
shrinking /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2/bin/sway
gzipping man pages under /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2/bin
patching script interpreter paths in /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2
checking for references to /build in /nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2...
/nix/store/7q5l43rakx8lhj9a25lzg07r80pcgckx-sway-0.15.2
/nix/store/8m5zj9xzb4vk7npvd1jqasqdx0axd9kl-sway-beta-1.0-beta.1
```
