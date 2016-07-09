From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Sat, 09 Jul 2016 11:21:13 +0000
Message-ID: <16735.c231529454@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-231529454
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so there should be (soon) patches for most packages to use the new version.

That's good news.  Might I suggest you throw in libpng 1.6.23 in there as well? The old 1.2.56 branch you've already noticed being upgraded due to a security concern wasn't the only thing I wanted to PR but I didn't want to burden a system-wide recompile over just a couple of bug-fixes.
However, since all the same packages are going to go through recompilation and libpng only had a few bug fixes between 1.6.21 and 1.6.23, maybe it's better to get both pulled in together?
Just a thought :D
