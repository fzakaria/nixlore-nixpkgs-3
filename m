From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: init at 4.12.0
Date: Tue, 25 Feb 2020 08:24:42 +0000
Message-ID: <81007.rc383720605@nixpkgs.nixlore.dev>
In-Reply-To: <81007.patch.9ab5fbfb9650@nixpkgs.nixlore.dev>
References: <81007@nixpkgs.nixlore.dev> <81007.patch.9ab5fbfb9650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81007#discussion_r383720605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thinkpad-scripts/default.nix b/pkgs/tools/misc/thinkpad-scripts/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = with python3Packages; [ sphinx ];
> +
> +  propagatedBuildInputs = with python3Packages; [ setuptools ];
> +
> +  meta = {
> +    description =
> +      "Screen rotation, docking and other scripts for ThinkPad® X220 and X230 Tablet";

Don't split lines please, it's harder to `git grep` that way..
