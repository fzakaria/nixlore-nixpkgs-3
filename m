From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: tileset regression
Date: Wed, 07 Nov 2018 10:37:41 +0000
Message-ID: <49819.c436580541@nixpkgs.nixlore.dev>
In-Reply-To: <49819@nixpkgs.nixlore.dev>
References: <49819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49819#issuecomment-436580541
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm weird. I'd like to dig into how the derivation works, but I'm not familiar with it, so it's going to take some time. Ideally, all of the files from the tileset dir should override those in ~/.local/share/df_linux. I was definitely working before the commit that broke dfhack, so I suspect it's something to do with 0d57159eca8f3bfc2d009da57a253298d127d0e4 -- probably the fixup step.
