From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-ftpd: 1.0.46 -> 1.0.47
Date: Wed, 28 Feb 2018 03:29:18 +0000
Message-ID: <35979.c369109711@nixpkgs.nixlore.dev>
In-Reply-To: <35979@nixpkgs.nixlore.dev>
References: <35979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35979#issuecomment-369109711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35979&attempt_id=4a326f76-24f2-42a3-80a9-00b78766d67a)

Partial log (click to expand)
```
shrinking /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/sbin/pure-ftpd
shrinking /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/sbin/pure-uploadscript
/nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47
shrinking /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/sbin/pure-ftpwho
gzipping man pages under /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/bin  /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/sbin 
patching script interpreter paths in /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47
checking for references to /tmp/nix-build-pure-ftpd-1.0.47.drv-0 in /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47...
moving /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/sbin/* to /nix/store/w574k17jp6zx54xy328z4c143lpzv87k-pure-ftpd-1.0.47/bin
```
