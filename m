From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zam-plugins: 3.10 -> 3.11
Date: Wed, 24 Jul 2019 17:54:37 +0000
Message-ID: <64825.c514734737@nixpkgs.nixlore.dev>
In-Reply-To: <64825@nixpkgs.nixlore.dev>
References: <64825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64825#issuecomment-514734737
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon When I try to install this package I get a checksum error:

```
hash mismatch in fixed-output derivation '/nix/store/rzdc1831031qqkzqxzx994gfks96j7sk-zam-plugins-af33805':
  wanted: sha256:1qbskhcvy2k2xv0f32lw13smz5g72v0yy47zv6vnhnaiaqf3f2d5
  got:    sha256:1hfqazbqvybm2wyg47iwvp9jjr8znbkz8padnh0dnl3fbppb4hgj
```

This is currently preventing me from upgrading my system - would you mind taking a look?
