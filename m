From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ntfy
Date: Mon, 14 Mar 2016 15:22:39 +0000
Message-ID: <13894.c196366010@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894#issuecomment-196366010
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the same as `nix-build --option build-use-sandbox true`? I tried it and I don't get any errors.

I see that on my machine some dependencies are downloaded from _pypi_ while hydra rejects it. It would be a lot easier when errors like these  would be repeatable. Right now I see passing build on my machine, [on travis](https://travis-ci.org/NixOS/nixpkgs/builds/114714151) and [hydra](https://hydra.nixos.org/build/33064171) :/
