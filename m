From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use gcc7?
Date: Sat, 07 Oct 2017 08:27:25 +0000
Message-ID: <30179.c334919460@nixpkgs.nixlore.dev>
In-Reply-To: <30179@nixpkgs.nixlore.dev>
References: <30179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30179#issuecomment-334919460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People typically want either:
 - the "rolling updates" style and those follow nixos-unstable channel (or even git master), or
 - the "stable release" style and those tend not to like big automatic jumps.

Last three release cycles were 6-month ones, and it's likely we will keep that for some more time.  The manuals and package list on nixos.org show the latest stable release.
