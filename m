From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 05:06:47 +0000
Message-ID: <39790.c385600405@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385600405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=d8d271e1-2c0d-4d45-811b-55d81b11d7e5)

Attempted: dejagnu, dirmngr, gcal, inetutils, jwhois, moe, ocrad, vcdimager

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dmqpxq3y1v4ck5lfv044a2kmfdjzi7r1-vcdimager-2.0.1
checking for references to /build in /nix/store/dmqpxq3y1v4ck5lfv044a2kmfdjzi7r1-vcdimager-2.0.1...
/nix/store/9yw8hjbvj7gbyc78ryvq0yjfrnwr2kh0-dejagnu-1.6
/nix/store/jrzr19ffqny4qfcy7rlynhyx3l9h718w-dirmngr-1.1.1
/nix/store/awsjwjz90glr5nav1aj3c5mfb8z1fci0-gcal-4.1
/nix/store/kk2ll0fwdb8mhf35lmgypbgpjr9av3cq-inetutils-1.9.4
/nix/store/h40wy6j6w2kxajmdi84y8gcylzc627gv-jwhois-4.0
/nix/store/bqjzgirz1szynqk4fhkqcaz20ksys3mj-moe-1.9
/nix/store/196p4y14gsz1f9ciirpr36d4a9bh074n-ocrad-0.26
/nix/store/dmqpxq3y1v4ck5lfv044a2kmfdjzi7r1-vcdimager-2.0.1
```
