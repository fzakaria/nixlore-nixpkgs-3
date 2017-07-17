From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Mon, 17 Jul 2017 12:39:17 +0000
Message-ID: <27198.rc127696293@nixpkgs.nixlore.dev>
In-Reply-To: <27198.patch.07b2f752ebf8@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev> <27198.patch.07b2f752ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#discussion_r127696293
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A tool for sequential logic synthesis and formal verification";
> +    homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
> +    license     = stdenv.lib.licenses.mit;
> +    platforms   = stdenv.lib.platforms.unix;
> +    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];

are you @thoughtpolice ?
