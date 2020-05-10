From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 06:46:11 +0000
Message-ID: <87450.rc422597232@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r422597232
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -36,129 +36,202 @@ The Nix and NixOS manuals explain how packages are generally installed. In the
> [...]
>  ```nix
>  with import <nixpkgs> {};
> -
>  (python38.withPackages (ps: [ps.numpy ps.toolz])).env
>  ```
>  
> -Executing `nix-shell` gives you again a Nix shell from which you can run Python.
> +And then at the cmdline, just typing `nix-shell` produces the same environment

command line
