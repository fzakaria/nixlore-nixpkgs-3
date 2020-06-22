From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: mktextfm: mf command not found
Date: Mon, 22 Jun 2020 18:38:26 +0000
Message-ID: <17717.c647702962@nixpkgs.nixlore.dev>
In-Reply-To: <17717@nixpkgs.nixlore.dev>
References: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717#issuecomment-647702962
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that the problem was solved for my by adding the `metafont` line below:

I guess, the general rule of thumb is that if it doesn't reproduce with scheme-full, it's likely not a bug. In this case, as @vcunat, mentioned it's a feature:

https://github.com/NixOS/nixpkgs/blob/3c3840ecd641489c6c0c6ddae2ba75c748a1457d/pkgs/tools/typesetting/tex/texlive/default.nix#L49-L59
