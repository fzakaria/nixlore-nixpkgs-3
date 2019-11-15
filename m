From: "JoeDupuis" <JoeDupuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xerox6280: init at 1.0-1
Date: Fri, 15 Nov 2019 18:14:37 +0000
Message-ID: <73465.rc346948419@nixpkgs.nixlore.dev>
In-Reply-To: <73465.rc346936259@nixpkgs.nixlore.dev>
References: <73465@nixpkgs.nixlore.dev> <73465.rc346936259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73465#discussion_r346948419
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/xerox6280/default.nix b/pkgs/misc/cups/drivers/xerox6280/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, rpm, cpio} :
> +stdenv.mkDerivation {
> +  pname = "Xerox-Phaser-6280";
> +  version = "1.0-1";

Not sure what happened there. Thought I copy pasted it from upstream. Fixed
