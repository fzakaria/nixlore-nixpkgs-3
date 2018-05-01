From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.0.258 -> 3.93.1.1
Date: Tue, 01 May 2018 07:48:26 +0000
Message-ID: <39797.c385618870@nixpkgs.nixlore.dev>
In-Reply-To: <39797@nixpkgs.nixlore.dev>
References: <39797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39797#issuecomment-385618870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39797&attempt_id=39aab68a-3bf9-426e-8b8d-6f25e8e41d30)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
ar: `u' modifier ignored since `D' is the default (see `U')
  AR       libdepixelize/libdepixelize.a
ar: `u' modifier ignored since `D' is the default (see `U')
  AR       2geom/lib2geom.a
ar: `u' modifier ignored since `D' is the default (see `U')
  CXXLD    inkscape
  CXXLD    inkview
building of '/nix/store/p7l43adq4qsvyqvydxka443c3amddkzr-inkscape-0.92.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/bjh0jcd9bpf7cflkbhvp3s3lw66bwdlk-adapta-gtk-theme-3.93.1.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bjh0jcd9bpf7cflkbhvp3s3lw66bwdlk-adapta-gtk-theme-3.93.1.1.drv' failed
```
