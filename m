From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Thu, 22 Mar 2018 16:13:24 +0000
Message-ID: <37246.c375364412@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-375364412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=7a2e708c-7f54-4b38-9dae-67c26d17ab5b)

Attempted: chuck

Partial log (click to expand)
```
make: Leaving directory '/build/chuck-1.3.5.2/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2
shrinking /nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2/bin/chuck
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2/bin
patching script interpreter paths in /nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2
checking for references to /build in /nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2...
/nix/store/ilrcyzbnlzhd8xhsjyapx5gj93ykc7p9-chuck-1.3.5.2
```
