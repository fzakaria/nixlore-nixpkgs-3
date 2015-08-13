From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build non-deterministically
Date: Thu, 13 Aug 2015 23:19:18 +0000
Message-ID: <9212.c130876060@nixpkgs.nixlore.dev>
In-Reply-To: <9212@nixpkgs.nixlore.dev>
References: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-130876060
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems sane enough, it doesn't change any of the logic of the compilation.

On Thu, Aug 13, 2015, 16:14 Tuomas Tynkkynen notifications@github.com
wrote:

> Seems like it's this one:
> https://gcc.gnu.org/bugzilla/show_bug.cgi?id=61899
> 
> Probably we could steal this patch file (found via some relevant
> googling):
> https://github.com/openembedded/oe-core/blob/master/meta/recipes-devtools/gcc/gcc-4.9/0054-gcc-Makefile.in-fix-parallel-building-failure.patch
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-130875065.
