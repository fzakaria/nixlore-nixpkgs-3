From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Mon, 09 Nov 2015 20:25:31 +0000
Message-ID: <10233.c155182568@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-155182568
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Radical!

> On Nov 9, 2015, at 15:24, davidak notifications@github.com wrote:
> 
> yesterday i installed 2 VMs and can't use vim on the live cd :(
> 
> i don't want to configure anything in an installation environment.
> 
> it are basically this two setting:
> 
> " Use Vim settings, rather than Vi settings (much better!).
> " This must be first, because it changes other options as a side effect.
> set nocompatible
> 
> " allow backspacing over everything in insert mode
> set backspace=indent,eol,start
> ―
> Reply to this email directly or view it on GitHub.
