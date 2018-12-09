From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Metamath: init at 0.167
Date: Sun, 09 Dec 2018 00:03:22 +0000
Message-ID: <51764.rc240020074@nixpkgs.nixlore.dev>
In-Reply-To: <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
References: <51764@nixpkgs.nixlore.dev> <51764.patch.395b69a6a0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51764#discussion_r240020074
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +      The metamath program is an ASCII-based ANSI C program with a command-line
> +      interface. It was used (along with mmj2) to build and verify the proofs
> +      in the Metamath Proof Explorer, and it generated its web pages. The *.mm
> +      ASCII databases (set.mm and others) are also included in this derivation.
> +      '';
> +    homepage = "https://us.metamath.org";
> +    downloadPage = "http://us.metamath.org/downloads/metamath.tar.gz";

It doesn't look like download "page."
```suggestion
    downloadPage = "http://us.metamath.org/#downloads";
```
