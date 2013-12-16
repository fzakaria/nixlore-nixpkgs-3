From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Mon, 16 Dec 2013 08:07:02 +0000
Message-ID: <386.c30642568@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-30642568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DanielOertwig: That's difficult to estimate, and I'm very unlikely to do anything for it before Christmas, I'm not even sure what problems are in stdenv-updates, etc (I hope for January at most). You can cherry-pick the change (as well as other with different prefix than /nix/store), because living on unchanged channel has practically no benefits when you can't use its binaries anyway.
