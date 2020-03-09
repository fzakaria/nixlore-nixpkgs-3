From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Mon, 09 Mar 2020 22:05:45 +0000
Message-ID: <82185.rc389988058@nixpkgs.nixlore.dev>
In-Reply-To: <82185.patch.1968755fff9c@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.patch.1968755fff9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r389988058
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, anki
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "ankisyncd";
> +  version = "2.1.0";
> +  src = fetchFromGitHub {
> +    owner = "tsudoko";

@tsudoko Have you tried to ask for getting in @ankicommunity, so that it would be possible to have the more legitimate-looking url here?

This concern is not blocking merging though, as internet appears to confirm that the ankicommunity one is dead for the time being and yours is the current one.
