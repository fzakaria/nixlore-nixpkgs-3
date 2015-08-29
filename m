From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 16:57:42 +0000
Message-ID: <9522.c136009422@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-136009422
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to make nix throw an error message if two different versions of Qt get pulled pull-in ?

It will produce file collision warnings, but that's not the same as a failing build.

@domenkozar I don't know of a way to do this, do you?
