From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Sun, 26 Apr 2020 06:55:11 +0000
Message-ID: <85483.r400465021@nixpkgs.nixlore.dev>
In-Reply-To: <85483@nixpkgs.nixlore.dev>
References: <85483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483#pullrequestreview-400465021
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems OK, if the comments get fixed.  I could do that myself, but I want to wait for (your) feedback anyway before merging that.

I checked x86_64 and aarch64 a little, by building `knot-resolver` the three combinations (2.0 doesn't support aarch64; tests run luajit stuff inside).
