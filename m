From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Sun, 28 Aug 2016 11:47:33 +0000
Message-ID: <17587.c242970500@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587#issuecomment-242970500
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes are you willing to refactor this so that one derivations builds two outputs?

This should pass the limit and not repeat the same process of building twice (quite IO intensive).
