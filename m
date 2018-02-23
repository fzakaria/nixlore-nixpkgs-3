From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180202 -> 0.0.20180218
Date: Fri, 23 Feb 2018 17:07:41 +0000
Message-ID: <35406.c368072754@nixpkgs.nixlore.dev>
In-Reply-To: <35406@nixpkgs.nixlore.dev>
References: <35406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35406#issuecomment-368072754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35406&attempt_id=f4b32efe-c2ba-4039-9808-e234bf4b946c)

Partial log (click to expand)
```
  DEPMOD  4.15.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7gz3vfgfxbg8kw0nfzwifg8xb51q9xib-wireguard-0.0.20180218
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7gz3vfgfxbg8kw0nfzwifg8xb51q9xib-wireguard-0.0.20180218/lib 
patching script interpreter paths in /nix/store/7gz3vfgfxbg8kw0nfzwifg8xb51q9xib-wireguard-0.0.20180218
checking for references to /tmp/nix-build-wireguard-0.0.20180218.drv-0 in /nix/store/7gz3vfgfxbg8kw0nfzwifg8xb51q9xib-wireguard-0.0.20180218...
/nix/store/a3wbqazndk5xnyd79xnm29ihdgm7gnqx-wireguard-0.0.20180218
/nix/store/wz8qwdph1rqfizn90fmyhp6nzib0yrad-wireguard-0.0.20180218
/nix/store/7gz3vfgfxbg8kw0nfzwifg8xb51q9xib-wireguard-0.0.20180218
```
