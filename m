From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betaflight: init at 3.2.3
Date: Wed, 03 Jan 2018 09:50:54 +0000
Message-ID: <33365.rc159388084@nixpkgs.nixlore.dev>
In-Reply-To: <33365.patch.144b7d2acc56@nixpkgs.nixlore.dev>
References: <33365@nixpkgs.nixlore.dev> <33365.patch.144b7d2acc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33365#discussion_r159388084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/stm32/betaflight/default.nix b/pkgs/development/stm32/betaflight/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  "FRSKYF3"
> +]}:
> +
> +let
> +
> +  version = "3.2.3";
> +
> +in stdenv.mkDerivation rec {

Can you you add meta attributes, such as license, platforms, maintainers and homepage?
