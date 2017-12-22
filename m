From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 13:03:45 +0000
Message-ID: <32954.c353594561@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353594561
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I would be very grateful if a better solution was found &ndash; I had spent quite a lot of time on it and only came with this.  Upstream doesn't make maintenance releases (i.e. tarballs), fetching a hundred patches from git is cumbersome, and all is further hindered by glibc taking part in bootstrapping.
