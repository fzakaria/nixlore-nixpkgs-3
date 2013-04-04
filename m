From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Thu, 04 Apr 2013 14:28:41 +0000
Message-ID: <445.c15900392@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-15900392
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after reading some references I believe it's a very good idea. Broken builds should be only a tiny fraction in comparison with what 4.7 broke (except if one uses -Werror, but that's rare).

http://gcc.gnu.org/gcc-4.7/porting_to.html
http://gcc.gnu.org/gcc-4.8/porting_to.html
https://lists.fedoraproject.org/pipermail/devel/2013-January/175876.html
http://openbenchmarking.org/result/1303255-FO-GCC48INTE29
