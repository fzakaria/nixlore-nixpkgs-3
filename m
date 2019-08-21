From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.3 -> 4.8.5, unbreak
Date: Wed, 21 Aug 2019 15:36:22 +0000
Message-ID: <67119.c523513201@nixpkgs.nixlore.dev>
In-Reply-To: <67119@nixpkgs.nixlore.dev>
References: <67119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67119#issuecomment-523513201
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I got
```
hash mismatch in fixed-output derivation '/nix/store/ymn4pq2msn3k090g5zyy2g67s6p12q2c-qemu-xen':
  wanted: sha256:090ibcgs3xwmavk9yg2vaqr3xp9hirnfd3r40ccvrl49c5x58w3g
  got:    sha256:0lb7zd5nvr6znx47z93nbq4gj8xfb3622s8r2cvmpqmwnmlc3nd4
```
