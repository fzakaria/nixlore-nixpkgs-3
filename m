From: "gwhowell" <gwhowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Tue, 19 May 2015 13:39:59 +0000
Message-ID: <5655.c103498552@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-103498552
X-GitHub-Login: gwhowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logically, the modules for which bits are not found would be announced at
the end of

config.log

(and the screen output from the configure command)

Some advice on run time load paths would also be helpful.

Hopefully, these features are included in your fix.

Thanks,
Gary Howell

On Tue, May 19, 2015 at 9:12 AM, Domen Kožar notifications@github.com
wrote:

> This is fixed in master. Not sure it already propagated to channels
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-103479914.
