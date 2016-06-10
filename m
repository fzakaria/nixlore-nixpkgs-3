From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: package "mfirstuc"
Date: Fri, 10 Jun 2016 14:09:19 +0000
Message-ID: <15829.c225191950@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829#issuecomment-225191950
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashes are correct, could you please also include it as a dependency of collection-latexextra?

Just add `deps."mfirstuc" = tl."mfirstuc";` around line 5442 in `pkgs/tools/typesetting/tex/texlive-new/pkgs.nix`
