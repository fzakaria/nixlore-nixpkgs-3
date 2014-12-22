From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Mon, 22 Dec 2014 07:49:57 +0000
Message-ID: <5392.c67810288@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67810288
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I expect that the name matters only to give as-close-as-possible impression to people that read the code.

I would expect `cc`/`CC` better understandable, as it already seems a **de facto standard** name for the default c compiler; even the location `/usr/bin/cc` is often used (Fedora, Ubuntu, Gentoo, maybe Mac OS X as well). Also, autotools-based stuff tend to use `$CC` a lot (and derived names)... I suspect this all comes from UNIX history, but that's not really important.
