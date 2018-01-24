From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrapping Nix to custom location fails
Date: Wed, 24 Jan 2018 17:27:55 +0000
Message-ID: <34236.c360210480@nixpkgs.nixlore.dev>
In-Reply-To: <34236@nixpkgs.nixlore.dev>
References: <34236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34236#issuecomment-360210480
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/lab2/pc_nix_store/nix/store/r0yijig8xsz0hqmwkk0rs5fky7ndjkjm-stdenv.drv'...
building '/lab2/pc_nix_store/nix/store/6hxak7avgkjzky6a9fh3wmrih72qv155-stdenv.drv'...
output '/lab2/pc_nix_store/nix/store/w8whrym51gp7s2b4cj20v9xcbcxzbcyx-stdenv' is not allowed to refer to the following paths:
	/lab2/pc_nix_store/nix/store/90vhgpj6841rpn8zkb3f23gw8hbmsd5c-bootstrap-tools
	/lab2/pc_nix_store/nix/store/z09xs9nbxkb27mw3nhhk2jvwwgzirka7-busybox
output '/lab2/pc_nix_store/nix/store/3hcb67m139bhn64b0b8v2d70k5dd7raz-stdenv' is not allowed to refer to the following paths:
	/lab2/pc_nix_store/nix/store/90vhgpj6841rpn8zkb3f23gw8hbmsd5c-bootstrap-tools
	/lab2/pc_nix_store/nix/store/z09xs9nbxkb27mw3nhhk2jvwwgzirka7-busybox
```
