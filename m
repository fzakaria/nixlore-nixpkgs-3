From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.35 -> 3.36.1
Date: Tue, 17 Apr 2018 02:33:42 +0000
Message-ID: <38974.c381812161@nixpkgs.nixlore.dev>
In-Reply-To: <38974@nixpkgs.nixlore.dev>
References: <38974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38974#issuecomment-381812161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38974&attempt_id=60efeb32-bafe-48ba-a5f8-065b55fddf21)

Attempted: nspr, nss

Partial log (click to expand)
```
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/9iah9j4frxrkf530cqd3ryssmhqb406a-nss-3.36.1/bin to /nix/store/654ix5bwmnswv4amys21fvimgmpjzwj6-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/9iah9j4frxrkf530cqd3ryssmhqb406a-nss-3.36.1': Directory not empty
Moving /nix/store/654ix5bwmnswv4amys21fvimgmpjzwj6-nss-3.36.1-tools/bin/nss-config to /nix/store/xc96h7xhsw2mfz1hrsfah8gsprdvnclq-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/654ix5bwmnswv4amys21fvimgmpjzwj6-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/9iah9j4frxrkf530cqd3ryssmhqb406a-nss-3.36.1/lib/libcrmf.a to /nix/store/xc96h7xhsw2mfz1hrsfah8gsprdvnclq-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/9iah9j4frxrkf530cqd3ryssmhqb406a-nss-3.36.1/lib': Directory not empty
/nix/store/g7i42bl5piiqn8cyf08p075v06p6izq1-nspr-4.19
/nix/store/9iah9j4frxrkf530cqd3ryssmhqb406a-nss-3.36.1
```
