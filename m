From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: some packages don't propagate `python` causing "nix-shell -p" to fail
Date: Thu, 01 Sep 2016 14:44:35 +0000
Message-ID: <17679.c244101540@nixpkgs.nixlore.dev>
In-Reply-To: <17679@nixpkgs.nixlore.dev>
References: <17679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17679#issuecomment-244101540
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, propagated build inputs are generally a bad thing IMHO. For Perl packages I always do `nix-shell -p perl perlPackages.Foo ...`.
