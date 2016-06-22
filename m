From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 22 Jun 2016 16:43:35 +0000
Message-ID: <16391.c227804026@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227804026
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I see that they use SVN internally, can  fetchsvn give us more stable result? Or may be special downloader for TL stuff, derived from tlmgr?

Another option is returning back to big tarball based snapshots, but use them as unpacked/fixed-output, and populate with symlinks.
