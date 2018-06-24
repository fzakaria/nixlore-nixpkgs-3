From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.0.2 -> 2.0.3
Date: Sun, 24 Jun 2018 09:26:58 +0000
Message-ID: <42515.c399742520@nixpkgs.nixlore.dev>
In-Reply-To: <42515@nixpkgs.nixlore.dev>
References: <42515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42515#issuecomment-399742520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42515&attempt_id=19a19940-398e-4e46-86dd-92b0e1b0e491)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/sbin/veritysetup
shrinking /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/sbin/cryptsetup
shrinking /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/lib/libcryptsetup.so.12.3.0
gzipping man pages under /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/lib  /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/sbin
patching script interpreter paths in /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3
checking for references to /build in /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3...
moving /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/sbin/* to /nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3/bin
/nix/store/4rpcykzln1gxphpy4205ngcil2ylahfg-cryptsetup-2.0.3
```
