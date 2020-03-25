From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Wed, 25 Mar 2020 00:30:23 +0000
Message-ID: <83114.c603574416@nixpkgs.nixlore.dev>
In-Reply-To: <83114@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#issuecomment-603574416
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier, does this work for you now, at least with `python27.withPackages (ps: [ps.gwyddion])`?  I had another python 2.7 package that was confusing me about propagated dependencies; it should be fixed now.

In theory, this should build on macOS; maybe Damien could test it?  The python API is enormously useful for consistent mass conversion of AFM images.
