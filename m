From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Thu, 07 Jul 2016 05:07:44 +0000
Message-ID: <16735.c230980259@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-230980259
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra I was afraid of that. I simply don't own the compute for all of that so I ended up raising an issue and moved along to other problems.

The steps I would have taken if I could skip travis checking and force merging is this:
1. Refactor to reserve the librsvg namespace to the newest version of librsvg.
2. Change all the current packages to explicitly depend on the old 2.40.9 version.
3. Let maintainers upgrade each package as the need arises. New submission will naturally depend on the running version.

This will save up on a lot of time and compute and will be the "right thing" to in the long term.
