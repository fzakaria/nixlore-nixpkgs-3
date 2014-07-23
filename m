From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x-updates status
Date: Wed, 23 Jul 2014 19:23:03 +0000
Message-ID: <3147.c49922127@nixpkgs.nixlore.dev>
In-Reply-To: <3147@nixpkgs.nixlore.dev>
References: <3147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3147#issuecomment-49922127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: what about me merging x-updates directly to master, like tomorrow? I thought you wanted to do it at once with staging, but I see quite lots of build regressions against master in there, whereas x-updates has practically none by itself.

It's true that x-updates is significantly longer than originally intended (in both time and contents), mostly because it took me several days of work to fixup the freetype-2.5 update. That's why I'd like to merge it fast.
- staging (with x-updates): http://hydra.nixos.org/eval/1138961?compare=1138350#tabs-now-fail
- x-updates: http://hydra.nixos.org/eval/1139014?compare=1138350#tabs-now-fail
