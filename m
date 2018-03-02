From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix permanent redirct issues detected by Repology
Date: Fri, 02 Mar 2018 06:10:04 +0000
Message-ID: <36107.rc171770749@nixpkgs.nixlore.dev>
In-Reply-To: <36107.patch.a2e1dae1745a@nixpkgs.nixlore.dev>
References: <36107@nixpkgs.nixlore.dev> <36107.patch.a2e1dae1745a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36107#discussion_r171770749
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/unoconv-python3.patch b/pkgs/tools/text/unoconv/unoconv-python3.patch
> @@ -357,10 +357,10 @@ index 30e6706..f72cf08 100755
>   #        debug_office()
>  -        print >>sys.stderr, "unoconv: Cannot find a suitable office installation on your system."
>  -        print >>sys.stderr, "ERROR: Please locate your office installation and send your feedback to:"
> --        print >>sys.stderr, "       http://github.com/dagwieers/unoconv/issues"

This will break the patch
