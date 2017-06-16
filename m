From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Fri, 16 Jun 2017 08:00:00 +0000
Message-ID: <26600.c308960677@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-308960677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seccomp itself can probably do it, but not on Darwin (as Eelco wrote), which is why I was thinking of the wrappers.  (Though parsing the arguments in all edge cases probably wouldn't be trivial in the wrappers.)  Still, I don't *think* the Darwin sandbox disallows the bits ATM :-)
