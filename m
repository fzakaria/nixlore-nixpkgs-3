From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't work for setting separateDebugInfo
Date: Wed, 14 Sep 2016 21:39:17 +0000
Message-ID: <10721.c247163581@nixpkgs.nixlore.dev>
In-Reply-To: <10721@nixpkgs.nixlore.dev>
References: <10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10721#issuecomment-247163581
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original request for "some way to re-call the original mkDerivation invocation with new arguments" is precisely the new `overrideAttrs` function I introduce in #17886.
