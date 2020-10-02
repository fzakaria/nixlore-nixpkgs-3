From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Fri, 02 Oct 2020 16:36:24 +0000
Message-ID: <287.c702834891@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-702834891
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked in multiple places but it seems to me that the use of TeX within Nix/Nixos is not very well documented. While there is a (short) Wiki entry (https://nixos.wiki/wiki/TexLive), there are a couple of re-occurring themes that show up in the issues again and again:

- OP wants to use a self-made (self-hosted) package (=tex-package/sty) 
- OP wants to use a package from Texlive (and probably on CTAN) that is not in nixpkgs
- OP wants to use a package that is on CTAN, but not in Texlive

In the forums the typical response to these types of request is: Here is a link to the derivation that I made for this other package, you can adapt it to your use-case. While this probably does work, it's a significant burden, therefore it seems worthwhile to 

- document the usage of CTAN packages generically or
- provide wrapper functions for CTAN-package inclusion.

I am not proficient in writing these functions, but it looks a sufficiently good idea to me that I kindly request it from the Texlive maintainers of nixpkgs.

@veprbl
