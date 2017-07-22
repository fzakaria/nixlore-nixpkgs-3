From: "kwquick" <kwquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ABC verifier library in addition to the executable.
Date: Sat, 22 Jul 2017 04:51:15 +0000
Message-ID: <27198.rc128889457@nixpkgs.nixlore.dev>
In-Reply-To: <27198.rc127696293@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev> <27198.rc127696293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198#discussion_r128889457
X-GitHub-Login: kwquick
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

No, sorry.  I'll fix this, thank you for catching it.
