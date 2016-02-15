From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Mon, 15 Feb 2016 20:14:01 +0000
Message-ID: <4491.c184369255@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-184369255
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone raised the issue upstream to see if they can just switch that
process over to a more sensible hash?
On Mon, Feb 15, 2016 at 15:12 Michael Raskin notifications@github.com
wrote:

> > @7c6f434c LibreOffice's main download page took me here:
> > http://download.documentfoundation.org/libreoffice/stable/5.1.0/mac/x86_64/LibreOffice_5.1.0_MacOS_x86-64.dmg.mirrorlist
> > which seems to provide a fine sha256.
> 
> It has around a metric ton of inner dependencies that are built in some
> special ways inside LO build. They are listed in downloads.lst — with
> md5 sums. And they are, ahem, quite numerous. Some of them have been
> factored out, but I remember returning some of them back into the LO
> build becuase of heavy breakage.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-184368970.
