From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:49:07 +0000
Message-ID: <70754.rc410051317@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.7986bff1c4a1@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.7986bff1c4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410051317
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/extensions/oauth2.nix b/pkgs/development/libraries/signond/extensions/oauth2.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "signon-plugin-oauth2";
> +  version = "0.24";
> +
> +  src = fetchgit {

Same here regarding `fetchgit`.
