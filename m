From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Thu, 06 Sep 2018 22:35:54 +0000
Message-ID: <46220.c419263402@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-419263402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=60d2c56e-44d8-47fd-b89c-a3909e7adf40)

Attempted: p11-kit

Partial log (click to expand)
```
/nix/store/74yipms4lca028jqyb2w9jj8i1gphfb6-p11-kit-0.23.14/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/74yipms4lca028jqyb2w9jj8i1gphfb6-p11-kit-0.23.14...
shrinking RPATHs of ELF executables and libraries in /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev
shrinking /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev/bin/trust
shrinking /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev/bin/p11-kit
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev/lib  /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev/bin
patching script interpreter paths in /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev
checking for references to /build in /nix/store/3jrmhylflh6cx58b6nwhj82rh1llw8dc-p11-kit-0.23.14-dev...
/nix/store/74yipms4lca028jqyb2w9jj8i1gphfb6-p11-kit-0.23.14
```
