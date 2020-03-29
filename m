From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 18:35:50 +0000
Message-ID: <83667.c605680215@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605680215
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes @Fridh beat me to it. The intension I always assumed was to have `dev` outputs everywhere, though I am not sure how well that works with all languages.
