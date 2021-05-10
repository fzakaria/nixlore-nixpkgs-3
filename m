From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colobot: init at 0.1.12-alpha
Date: Mon, 10 May 2021 17:20:56 +0000
Message-ID: <85419.rc629537248@nixpkgs.nixlore.dev>
In-Reply-To: <85419.patch.854920d7878c@nixpkgs.nixlore.dev>
References: <85419@nixpkgs.nixlore.dev> <85419.patch.854920d7878c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85419#discussion_r629537248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen
> +    gettext
> +    librsvg
> +    perl
> +    python27

Can we use python3?
