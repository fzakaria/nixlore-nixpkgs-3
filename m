From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc + LaTeX? Compose/sequence derivations?
Date: Sun, 04 Dec 2016 20:02:51 +0000
Message-ID: <20887.c264727026@nixpkgs.nixlore.dev>
In-Reply-To: <20887@nixpkgs.nixlore.dev>
References: <20887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20887#issuecomment-264727026
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't see any argument in [https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/nix/default.nix](runLaTeX) that allows me to provide a pre-build argument. Could I maybe use overrideDerivation to add a pre-processing step?
