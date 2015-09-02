From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 15:03:37 +0000
Message-ID: <287.c137115668@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137115668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot to fix that TODO (read comments above your changed lines for details). For a quick work around, run `nix-prefetch-url --type md5 http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/archive/tetex.tar.xz` instead of that patch of yours.
