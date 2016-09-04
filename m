From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Sun, 04 Sep 2016 11:00:22 +0000
Message-ID: <16391.c244596563@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-244596563
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: can we mirror the tarballs? All of them take 2.1 GB. If that's too much, without `*.doc.* *.source.*` it's only ~0.7 GB.

Note: `copy-tarballs.pl` seems to find them, but I'd like to purge their hashes before merging, as they would take excessive amount of space in git history - I want to keep only the unpacked fixed-output sha1s.
