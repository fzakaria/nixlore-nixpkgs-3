From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pull module blacklist from Ubuntu and use it by default
Date: Sun, 02 Feb 2014 08:52:05 +0000
Message-ID: <1618.c33895456@nixpkgs.nixlore.dev>
In-Reply-To: <1618@nixpkgs.nixlore.dev>
References: <1618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1618#issuecomment-33895456
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so now instead of bazaar it just fetches a few-kilobyte source. I also fixed references to some binaries (to `/run/booted-system/sw` or stdenv deps).

Until we want to remove lines in the lists, I would keep it this way, so updating is just a matter of changing name and hash. Any comments/ideas? (Otherwise I'm merging in a few days.)
