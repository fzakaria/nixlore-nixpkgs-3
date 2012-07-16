From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Mon, 16 Jul 2012 21:23:52 +0000
Message-ID: <49.c7019691@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-7019691
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some fixes of `lambdabot-4.2.3.2` https://github.com/DanBurton/lambdabot-remedies#fixing-lambdabot

Is there a way to create some `*.nix` configuration that will do that steps:

```
$ cabal unpack lambdabot
$ cd lambdabot-4.2.3.2
$ wget -O lambdabot.cabal https://raw.github.com/DanBurton/lambdabot-remedies/master/lambdabot.cabal
$ cabal install
```

and create correct `/nix/store/...` record?
