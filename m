From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Sat, 21 Apr 2018 20:04:08 +0000
Message-ID: <31724.c383325995@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-383325995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31724&attempt_id=3dcd1574-c3a8-4eaf-993e-294455c88ca3)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gvqf174zp0gh68pzpik1zsd0q52jg031-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/gvqf174zp0gh68pzpik1zsd0q52jg031-bind-9.12.1-dnsutils
checking for references to /build in /nix/store/gvqf174zp0gh68pzpik1zsd0q52jg031-bind-9.12.1-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/0kwsxpv4s1118ban1rirznbvxji21x6d-bind-9.12.1-host
shrinking /nix/store/0kwsxpv4s1118ban1rirznbvxji21x6d-bind-9.12.1-host/bin/host
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kwsxpv4s1118ban1rirznbvxji21x6d-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/0kwsxpv4s1118ban1rirznbvxji21x6d-bind-9.12.1-host
checking for references to /build in /nix/store/0kwsxpv4s1118ban1rirznbvxji21x6d-bind-9.12.1-host...
/nix/store/94ijrb5lbr5rirlcmmj78bnwyxsnaipj-bind-9.12.1
```
