From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveCore fails to install on Mac OS X
Date: Wed, 23 Dec 2015 07:24:56 +0000
Message-ID: <7571.c166822286@nixpkgs.nixlore.dev>
In-Reply-To: <7571@nixpkgs.nixlore.dev>
References: <7571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7571#issuecomment-166822286
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This old `texLive` infrastructure is deprecated now that we have the `texlive` attribute. It should work on Darwin as well (report if it doesn't; I can't test it myself). Basic user docs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/default.nix#L1
