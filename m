From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix doCheck properly, cleanup
Date: Fri, 11 Dec 2015 10:36:14 +0000
Message-ID: <11527.c163905101@nixpkgs.nixlore.dev>
In-Reply-To: <11527@nixpkgs.nixlore.dev>
References: <11527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11527#issuecomment-163905101
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and some CPU time. I would actually prefer that generation of documentation was stripped from stdenv bootstrapping completely, but the suggestion above can be done in any case (and easily). We should perhaps build docs as a separate derivation for gcc and similar packages.
