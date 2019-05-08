From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran: many versions
Date: Wed, 08 May 2019 14:26:46 +0000
Message-ID: <61130.c490507604@nixpkgs.nixlore.dev>
In-Reply-To: <61130@nixpkgs.nixlore.dev>
References: <61130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61130#issuecomment-490507604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really a problem AFAIK, but assuming the builds are very unlikely to be useful, it seems quite a waste of resources.  For gcc I guess we might also remove some, but C(++) are far more widespread than fortran nowadays, so It seems harder to determine they won't be useful (e.g. the relatively fresh RHEL/CentOS 7 uses gcc 4.8 by default).

EDIT: I reacted to the post just below &ndash; no idea why GitHub switched the two posts.
