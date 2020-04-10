From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not compile on pkgsMusl after the ld.gold change
Date: Fri, 10 Apr 2020 21:39:44 +0000
Message-ID: <84670.c612229791@nixpkgs.nixlore.dev>
In-Reply-To: <84670@nixpkgs.nixlore.dev>
References: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-612229791
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you see that on my bug report on https://sourceware.org/bugzilla/show_bug.cgi?id=23856 somebody commented:

> I've hit this on Alpine too and adding `-fPIE` to CFLAGS does indeed fix his.

Perhaps we could try that as well (I think that's what was suggested [above](https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-611097708))?

@bgamari do you have an opinion on that?
