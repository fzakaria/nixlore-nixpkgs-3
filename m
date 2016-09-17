From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Define what unfree means
Date: Sat, 17 Sep 2016 08:51:04 +0000
Message-ID: <18557.c247758074@nixpkgs.nixlore.dev>
In-Reply-To: <18557@nixpkgs.nixlore.dev>
References: <18557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18557#issuecomment-247758074
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Sep 16, 2016 at 11:54:57AM -0700, Vladimír Čunát wrote:

> Well, the whole `meta.license` thing tends to be vague. For example, there are loads of packages where different _source_ files come under different licenses; not all of those necessarily affect the resulting binary files, etc.
> 
> Personally, when I care for precise info, I go to corresponding [Debian copyright file](http://metadata.ftp-master.debian.org/changelogs//main/b/bash/bash_4.3-11_copyright).
> 
> IMHO the very purpose of `licenses.unfree` is that you don't want to go into details about that non-standard license, often a long custom EULA text.

I'm not trying to talk about how precise things are, we don't have a way to say
a package is under a nonfree license, just different opinions what
licenses.unfree means.

> ## 
> 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/18557#issuecomment-247679463
