From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: res missing from texlive
Date: Tue, 22 Jan 2019 05:20:24 +0000
Message-ID: <54451.c456274619@nixpkgs.nixlore.dev>
In-Reply-To: <54451@nixpkgs.nixlore.dev>
References: <54451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54451#issuecomment-456274619
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texlive, the TeX distribution, doesn't package each and every package from CTAN. I guess the problem with "res" is that it's not released under a free software license, so texlive can't include that (see Basic requirements in https://www.tug.org/texlive/pkgcontrib.html). In nixpkgs we are just providing what texlive includes.

**edit:** related #21334 #21577
