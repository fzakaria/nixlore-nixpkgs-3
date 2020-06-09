From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Tue, 09 Jun 2020 10:42:13 +0000
Message-ID: <59595.c641204664@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-641204664
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm using my patch for ~two years with zero maintenance so far...

The point of my patch is to have fallback configurable with an environment variable. True, for Steam and nix-on-non-NixOS normal ld fallback will probably suffice, but I did it for nixGL-like things, i.e. wrappers, not chroots.
