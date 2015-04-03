From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use libvpx-git on Darwin
Date: Fri, 03 Apr 2015 17:42:09 +0000
Message-ID: <7156.c89372303@nixpkgs.nixlore.dev>
In-Reply-To: <7156@nixpkgs.nixlore.dev>
References: <7156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7156#issuecomment-89372303
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we shouldn't do this, yes libvpx is a broken pile of garbage, but the upstream git is even worse, it took me a lot of fiddling to even find a semi stable commit, looking at macports and homebrew, the stable 1.3.0 should build on darwin, it might just take a bit more work.

@vcunat
