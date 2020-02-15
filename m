From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.libffi fails in test suite
Date: Sat, 15 Feb 2020 04:20:13 +0000
Message-ID: <79863.c586552217@nixpkgs.nixlore.dev>
In-Reply-To: <79863@nixpkgs.nixlore.dev>
References: <79863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-586552217
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building static-haskell-nix on top of your patch here:

https://buildkite.com/nh2/static-haskell-nix/builds/291#8eed5f13-bcf1-48c8-b084-600150bad27b

Also noticed that another thing broke though:

* In that build, apparently I can no longer `previous.fetchurl.override`, it says `value is a function while a set was expected`.
