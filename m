From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not install texlive-full from nixpkgs
Date: Tue, 12 Jul 2016 06:21:37 +0000
Message-ID: <16876.c231947845@nixpkgs.nixlore.dev>
In-Reply-To: <16876@nixpkgs.nixlore.dev>
References: <16876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16876#issuecomment-231947845
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texLiveFull` is deprecated and AFAIK no longer maintained.  Please use `texlive.combined.scheme-full` if you want all of texlive.  You can also customize the new texlive packages to only include the packages you need, [see the manual for details](http://nixos.org/nixpkgs/manual/#sec-language-texlive).
