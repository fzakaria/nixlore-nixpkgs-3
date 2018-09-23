From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 09:34:24 +0000
Message-ID: <47209.c423803602@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423803602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=40b37be3-c556-49c4-8ec0-079d249788e0)

Attempted: hdf4

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/mbb4npppp0csk29qmdky8k4n22y308qp-hdf-4.2.14': Directory not empty
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/87zpazlzpzhg70nns8dnf3vn0b2jknp7-hdf-4.2.14-bin/bin
patching script interpreter paths in /nix/store/87zpazlzpzhg70nns8dnf3vn0b2jknp7-hdf-4.2.14-bin
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fdmc3n39l6202xzirq781zyrjgvggw9w-hdf-4.2.14-dev
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mbb4npppp0csk29qmdky8k4n22y308qp-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/mbb4npppp0csk29qmdky8k4n22y308qp-hdf-4.2.14
/nix/store/87zpazlzpzhg70nns8dnf3vn0b2jknp7-hdf-4.2.14-bin
```
