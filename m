From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 19:38:13 +0000
Message-ID: <13919.c196489641@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196489641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked, re-tested and pushed to 16.03 as well. All the three active branches should be OK now, although note that I only tested building.

I'm just finishing with forcing Hydra towards channel updates. Evaluator of the _-small channels is *very_ fast now; thanks to whoever has fixed that.
