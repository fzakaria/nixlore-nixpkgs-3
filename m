From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Sat, 09 Jul 2016 10:47:23 +0000
Message-ID: <16735.c231528286@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-231528286
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian is using 2.40.16 [in testing](https://packages.debian.org/source/stretch/librsvg) and unstable, so there should be (soon) patches for most packages to use the new version. But of course, even with that it can take quite some work to find and apply them in nixpkgs.

Note that travis is no (hard) requirement for merging at all; there are far too many false negatives.
