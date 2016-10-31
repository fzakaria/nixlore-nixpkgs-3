From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] munin: add version 2.999.3 and reworked service
Date: Mon, 31 Oct 2016 13:41:08 +0000
Message-ID: <20006.c257295999@nixpkgs.nixlore.dev>
In-Reply-To: <20006@nixpkgs.nixlore.dev>
References: <20006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20006#issuecomment-257295999
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I have to find out a solution for `PERL5LIB` problem first

```
cannot read ‘/nix/store/nri3v2g7yyiq21gf827z9f97yrcchdvi-PERL5LIB’, since path ‘/nix/store/d57r9rxx1l6mmsl73iyzk34qkjlv6yym-PERL5LIB.drv’ is not valid, at /home/travis/.nox/nixpkgs/lib/strings.nix:496:43
```
