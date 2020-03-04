From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: fix cpu usage in kres-gc-cache
Date: Wed, 04 Mar 2020 13:00:36 +0000
Message-ID: <81188.c594507095@nixpkgs.nixlore.dev>
In-Reply-To: <81188@nixpkgs.nixlore.dev>
References: <81188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81188#issuecomment-594507095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I normally backport minor releases of `knot-resolver`, so this would probably get in anyway.  The change is (slightly?) beneficial to all users that have the cache on a non-tmpfs, not just ZFS.
