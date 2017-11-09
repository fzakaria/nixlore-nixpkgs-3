From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtom{crypt,math}: update to 1.18.0 and 1.0.1 resp.
Date: Thu, 09 Nov 2017 21:06:35 +0000
Message-ID: <31376.c343291414@nixpkgs.nixlore.dev>
In-Reply-To: <31376@nixpkgs.nixlore.dev>
References: <31376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31376#issuecomment-343291414
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `libtommath` build on Darwin and kept `libtomcrypt` linux-only

The nixos-manual job of Travis jobset fails because of:
```shell
Package ‘oraclejre-8u151’ in /home/travis/build/NixOS/nixpkgs/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:80 has an unfree license (‘unfree’), refusing to evaluate.
```
Probably not related to my commits
