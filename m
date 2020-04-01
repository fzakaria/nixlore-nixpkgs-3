From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Wed, 01 Apr 2020 11:13:01 +0000
Message-ID: <83892.c607187062@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#issuecomment-607187062
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it depends, is this package usable?

I managed to use it with my student pro account and with a cloud session as they explain in [that doc link](https://reference.wolfram.com/language/WolframClientForPython/docpages/basic_usages.html#wolfram-cloud-interactions). As for the default path for the kernel - I'm sure users who have the kernel (`nixos.mathematica`) installed will manage to find the right path for an offline session.

> Also, is it worth the maintenance burden to be in nixpkgs?

Personally, I see my self using it in the future somehow - I like the capabilities of Wolfram / Mathematica and I feel very comfortable with Python - hence I think it'd be nice if we'll include it :).
