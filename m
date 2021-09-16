From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Thu, 16 Sep 2021 02:13:49 +0000
Message-ID: <35306.c920520439@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-920520439
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reviving this because there are so few posts about CLISP on NixOS and this took me a really long time to debug. Hopefully it saves someone.
> 
> My dirty solution to use `sbcl` (NOT `common-lisp.sh`!):
> ....

This really should be in the documentation somewhere, even if its just a work around for the moment. I have no idea what `common-lisp.sh` is supposed to do, nor `clwrapper.sh` or how to use them. At least with the above solution I can get hacking with common lisp and sbcl!
