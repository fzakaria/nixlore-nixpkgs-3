From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Technical Details section should be easier to fill out, more comprehensive, and usable in IRC
Date: Mon, 31 Jul 2017 12:36:37 +0000
Message-ID: <27758.c319054692@nixpkgs.nixlore.dev>
In-Reply-To: <27758@nixpkgs.nixlore.dev>
References: <27758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27758#issuecomment-319054692
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And then we will need a description of information disclousre risks by such a tool…

For example, `lsblk` will list LVM volume names, even for things not mounted and not included in configuration; `blkid /dev/sd*` will list partition labels, including those of unmounted USB keys.

I wonder if it is a good idea to have an expression in NixPkgs that depends on current time and has build log with sandboxing test information (there are many way to mess up config references, but the outcome is almost always in a very small set of posiibilities)
