From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kino-1.3.4 fixes; thanks to gentoo
Date: Sat, 21 Feb 2015 03:13:41 +0000
Message-ID: <6483.c75353013@nixpkgs.nixlore.dev>
In-Reply-To: <6483@nixpkgs.nixlore.dev>
References: <6483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6483#issuecomment-75353013
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is to not commit patches to the repo that are available for download.  Instead use `fetchpatch` or `fetchurl` to retrieve the patch, because patches are often not removed from nixpkgs after they are no longer needed or relevant.
