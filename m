From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 25 Jan 2016 20:22:59 +0000
Message-ID: <10306.c174650337@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-174650337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fooPackage.overrideDerivation` is `.override`-able, `lib.overrideDerivation` is not. See https://github.com/NixOS/nixpkgs/issues/4017 and 492dd14e78aebea0722dcb6becb2d6601ad51dc8.
