From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Haddocks with source hyperlinks unless doHscolour is false
Date: Wed, 28 May 2014 10:06:33 +0000
Message-ID: <2767.c44386702@nixpkgs.nixlore.dev>
In-Reply-To: <2767@nixpkgs.nixlore.dev>
References: <2767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2767#issuecomment-44386702
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice, this looks pretty good. Now, the only thing left to do that I feel is important is to add a parameter to `cabal` that enables/disables `--hyperlink-source` altogether, like `enableCheckPhase`, `enableSharedLibraries` do for these features.
