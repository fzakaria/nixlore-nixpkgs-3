From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.haven: fix installation
Date: Thu, 12 Jul 2018 09:42:24 +0000
Message-ID: <43408.c404454389@nixpkgs.nixlore.dev>
In-Reply-To: <43408@nixpkgs.nixlore.dev>
References: <43408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43408#issuecomment-404454389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43408&attempt_id=34cb5f3e-eb24-4137-ad07-cdeff014f04c)

Attempted: rPackages.haven

Partial log (click to expand)
```
** installing vignettes
** testing if installed package can be loaded
* DONE (haven)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ssrq8q46l11qw7fz48s3q985dfay2jdv-r-haven-1.1.2
shrinking /nix/store/ssrq8q46l11qw7fz48s3q985dfay2jdv-r-haven-1.1.2/library/haven/libs/haven.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ssrq8q46l11qw7fz48s3q985dfay2jdv-r-haven-1.1.2
checking for references to /build in /nix/store/ssrq8q46l11qw7fz48s3q985dfay2jdv-r-haven-1.1.2...
/nix/store/ssrq8q46l11qw7fz48s3q985dfay2jdv-r-haven-1.1.2
```
