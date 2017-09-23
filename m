From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Sat, 23 Sep 2017 21:18:05 +0000
Message-ID: <29108.c331670566@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-331670566
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way, I have adapted the PR should be okay because

1. the `conf` parameter can not mistakenly be set via `callPackage`
2. the ability to add patches with `overrideDerivation` / `overrideAttrs` is guaranteed

@globin I understand now why you don't want such interfaces, sounds logical ;)
