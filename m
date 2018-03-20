From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Tue, 20 Mar 2018 21:31:58 +0000
Message-ID: <37489.c374764046@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374764046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=35bd832e-ef2f-449b-8afa-fc57946f57e2)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/njnzjdfcgaw0nv1as7k10k0laz5y91cj-libxshmfence-1.3/lib
patching script interpreter paths in /nix/store/njnzjdfcgaw0nv1as7k10k0laz5y91cj-libxshmfence-1.3
checking for references to /build in /nix/store/njnzjdfcgaw0nv1as7k10k0laz5y91cj-libxshmfence-1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/j839mrgiyxszpgffip5rrx6d74ypnbf9-libxshmfence-1.3-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j839mrgiyxszpgffip5rrx6d74ypnbf9-libxshmfence-1.3-dev/lib
patching script interpreter paths in /nix/store/j839mrgiyxszpgffip5rrx6d74ypnbf9-libxshmfence-1.3-dev
checking for references to /build in /nix/store/j839mrgiyxszpgffip5rrx6d74ypnbf9-libxshmfence-1.3-dev...
/nix/store/njnzjdfcgaw0nv1as7k10k0laz5y91cj-libxshmfence-1.3
```
