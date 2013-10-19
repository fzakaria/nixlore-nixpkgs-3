From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX update broke texinfo support
Date: Sat, 19 Oct 2013 13:57:53 +0000
Message-ID: <1093.c26650200@nixpkgs.nixlore.dev>
In-Reply-To: <1093@nixpkgs.nixlore.dev>
References: <1093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1093#issuecomment-26650200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the LaTeX update 776adb5704262ecc884fc2d003988ffb23f4df0a broke texinfo support. The following error message now shows up in http://hydra.cryp.to/build/18389/log/raw, after the commit:
> 
>    Generating dvi... (env LANG= LC_MESSAGES= LC_ALL= LANGUAGE= texi2dvi -t @finalout  "/tmp/nix-build-autoconf-archive-tarball-v2013.06.09-38-ga6dc414.drv-0/git-export/doc/autoconf-archive.texi")
>    /nix/store/k06adx8ya5zqhch6q2wz9jylw2dwnrwx-texinfo-5.1/bin/texi2dvi: texinfo.tex appears to be broken:
>    This is pdfTeX, Version 3.1415926-2.5-1.40.14 (TeX Live 2013)
>     restricted \write18 enabled.
>    entering extended mode
>    (./txiversion.tex
>    ! I can't find file `texinfo.tex'.
>    l.1 \input texinfo.tex 
>                           @bye
>    (Press Enter to retry, or Control-D to exit)
>    Please type another input file name: 
>    ! Emergency stop.

Hm. On my notebook there are many texinfo.tex files in program 
repositories (like Grub2), not in TeXLive. 

What repository should I clone and what versions of Nixpkgs and this 
repository should I build to see «good» and «bad» build?

Thanks.
