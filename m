From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 15:12:22 +0000
Message-ID: <87914.rc426272283@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426265841@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426265841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426272283
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +mkDerivation {
> +  pname = "jamulus";
> +  version = "3.5.3";
> +  src = fetchFromGitHub {
> +    owner = "corrados";
> +    repo = "jamulus";
> +    rev = "5385f4f113884537c18109e01791149754fe96d5";

changed to the tag name. Or is there a good way to get "3_5_3" from the version "3.5.3"? (or change the version string?
