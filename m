From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Wed, 22 Jan 2020 21:44:40 +0000
Message-ID: <77979.rc369820416@nixpkgs.nixlore.dev>
In-Reply-To: <77979.patch.becf4017c565@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.patch.becf4017c565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r369820416
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, shared-mime-info
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nemo";
> +  version = "4.4.1";
> +
> +  # TODO: add plugins support as discussed here https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368344561

maybe link the issue https://github.com/NixOS/nixpkgs/issues/78327
