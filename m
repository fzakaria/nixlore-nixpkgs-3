From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: use ruby 2.3
Date: Sat, 12 Aug 2017 09:26:12 +0000
Message-ID: <28125.c321968787@nixpkgs.nixlore.dev>
In-Reply-To: <28125@nixpkgs.nixlore.dev>
References: <28125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28125#issuecomment-321968787
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for merging!

> Does this also affects 17.03?

It doesn't seems the case, asciidoctor works fine on 17.03:

```sh
$ $(nix-build -A asciidoctor -I nixpkgs=https://github.com/nixos/nixpkgs/archive/release-17.03.tar.gz)/bin/asciidoctor --version
Asciidoctor 1.5.5 [http://asciidoctor.org]
Runtime Environment (ruby 2.2.5p319 (2016-04-26) [x86_64-linux]) (lc:UTF-8 fs:UTF-8 in:- ex:UTF-8)
```
