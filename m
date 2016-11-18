From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex service: fix binaries in new RPM
Date: Fri, 18 Nov 2016 00:11:18 +0000
Message-ID: <20137.c261410615@nixpkgs.nixlore.dev>
In-Reply-To: <20137@nixpkgs.nixlore.dev>
References: <20137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20137#issuecomment-261410615
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this fix and confirmed it with Plex 1.2.7 myself. I'll fix the commit message and merge it, thanks @edude03!

@grahamc That's probably because the `master` version of Plex itself is out of date, and you only applied this patch and tried that; it doesn't have those new files in the old `1.0` version, but it DOES have them in 1.1 and beyond. However, Plex has now released 1.2.7 to the public, so both the version of the package _and_ this patch should be merged. I'll take care of both of these.
