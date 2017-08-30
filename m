From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.imagick fails to build: wand/MagickWand.h: No such file or directory
Date: Wed, 30 Aug 2017 19:55:13 +0000
Message-ID: <28727.c326100855@nixpkgs.nixlore.dev>
In-Reply-To: <28727@nixpkgs.nixlore.dev>
References: <28727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28727#issuecomment-326100855
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl  Indeed, that solves it. So this is a plea to cherry-pick 82a4c5e into the stable nixos-17.03 channel, but otherwise I can close it.
