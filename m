From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Fri, 03 Aug 2018 16:06:40 +0000
Message-ID: <43973.c410300440@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-410300440
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe  `pyocr` needs some additional patching in  https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyocr/paths.patch to use the correct value of `NIX_TESSDATA_PREFIX` everywhere. I don't know the package well enough to know exactly what to look for.
