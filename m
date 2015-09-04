From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Fri, 04 Sep 2015 12:59:50 +0000
Message-ID: <8705.c137729465@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-137729465
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, thanks for the reference about the Haskell naming, and for suggesting a compromise. But I'm afraid that having two names becomes a mess very quickly, so I'm more leaning towards reverting the PR. @vbgl, @ericbmerritt, you would prefer to have upstream names over a universal, e.g., dash based naming convention, right? I'll find a way to work with upstream names as well, I guess. ;)
