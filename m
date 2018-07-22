From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Sun, 22 Jul 2018 19:57:13 +0000
Message-ID: <43980.c406892334@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-406892334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=f67957f5-5bd0-4942-87c9-e1fc9b4117ec)

Attempted: skalibs, s6-linux-utils, execline, s6-portable-utils, s6-dns, s6-networking, s6-rc, s6

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1sgsdsln0xariggz6bwriskvxx6ksk91-s6-rc-0.3.0.0
checking for references to /build in /nix/store/1sgsdsln0xariggz6bwriskvxx6ksk91-s6-rc-0.3.0.0...
/nix/store/nrkm39r86iasgzxbp5g84x772wm4cwam-skalibs-2.6.0.1-lib
/nix/store/qci2k3b8cslfl0q3saqpsvsh69b1cpld-s6-linux-utils-2.4.0.2-bin
/nix/store/6pq3ryjsxy3lamvb1mj3476ni9p4qsj1-execline-2.3.0.3-bin
/nix/store/5mjc8dn6mkq5wlykvq773798frqm38m1-s6-portable-utils-2.2.1.1-bin
/nix/store/rsjmrbhjqp8vn37ph0yk798w0ihf5ckp-s6-dns-2.2.0.1-bin
/nix/store/m4wj0prlq6nfz0an9j4w6cvczj37k7qs-s6-networking-2.3.0.2-bin
/nix/store/drplvsgah9nswz2jf1l6fkrvif8dvzvm-s6-rc-0.3.0.0-bin
/nix/store/c697ccyws0dhimq57kp45i05kd7hj6sc-s6-2.6.1.1
```
