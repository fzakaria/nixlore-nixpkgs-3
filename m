From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libck: init at 0.7.0
Date: Tue, 29 Oct 2019 12:46:16 +0000
Message-ID: <72144.rc340051890@nixpkgs.nixlore.dev>
In-Reply-To: <72144.rc340040348@nixpkgs.nixlore.dev>
References: <72144@nixpkgs.nixlore.dev> <72144.rc340040348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72144#discussion_r340051890
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libck/default.nix b/pkgs/development/libraries/libck/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dontDisableStatic = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "High-performance concurrency research library";
> +    longDescription = ''
> +      Concurrency primitives, safe memory reclamation mechanisms and non-blocking data structures for the research, design and implementation of high performance concurrent systems.
> +    '';
> +    license = licenses.asl20;

good catch!
