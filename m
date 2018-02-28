From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-ftpd: 1.0.46 -> 1.0.47
Date: Wed, 28 Feb 2018 13:14:20 +0000
Message-ID: <35979.c369235188@nixpkgs.nixlore.dev>
In-Reply-To: <35979@nixpkgs.nixlore.dev>
References: <35979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35979#issuecomment-369235188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35979&attempt_id=dcb91f3f-b6aa-4cba-9547-3cb65b7c53d4)

Partial log (click to expand)
```
shrinking /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/bin/pure-pwconvert
shrinking /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/bin/pure-pw
shrinking /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/bin/pure-statsdecode
gzipping man pages under /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/bin  /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/sbin
patching script interpreter paths in /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47
checking for references to /build in /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47...
moving /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/sbin/* to /nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47/bin
/nix/store/1vlv7fyqm1mdr42f6lz96k3p8n1ipvl4-pure-ftpd-1.0.47
```
