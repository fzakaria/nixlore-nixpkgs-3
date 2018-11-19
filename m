From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 15:58:25 +0000
Message-ID: <50674.rc234675650@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.9d3108c3aee8@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.9d3108c3aee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234675650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -251,28 +252,27 @@ genericBuild
> [...]
> -   can be viewed as a filter over that transitive closure removing dependencies
> -   that are blatantly absurd.
> +   for dependency propagation can be given by assigning to each dependency two
> +   integers based one how its host and target platforms are offset from the
> +   depending derivation's platforms. Those offsets are given below in the
> +   descriptions of each dependency list attribute. Algorithmically, we traverse
> +   propagated inputs, accumulating every propagated dependency's propagated
> +   dependencys and adjusting them to account for the "shift in perspective"

dependencies
