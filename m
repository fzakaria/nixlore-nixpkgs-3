From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sun, 09 Apr 2017 12:50:44 +0000
Message-ID: <24708.c292783963@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292783963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I wrote wasn't much about my knowledge but about looking into our current expression and seeing how the `langFortran` switch is used.

My personal feeling is that doing more in a single derivation might bring additional complications, as we would need to add fortran executables and fortran libs as additional outputs, probably forcing us to move them from the place where install scripts put them.  Still, it *may* go OK.
