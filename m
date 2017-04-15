From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted reports incorrect partition schemes when zfs is present
Date: Sat, 15 Apr 2017 11:43:57 +0000
Message-ID: <24912.c294288209@nixpkgs.nixlore.dev>
In-Reply-To: <24912@nixpkgs.nixlore.dev>
References: <24912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24912#issuecomment-294288209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last parted release (3.2) is relatively old (almost 3 years), so I suppose we would better apply some patches, e.g. https://anonscm.debian.org/cgit/parted/debian/parted.git/tree/debian/patches/zfs.patch
