From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-cli: init at 0.2.0
Date: Fri, 30 Aug 2019 08:27:28 +0000
Message-ID: <67680.rc319408689@nixpkgs.nixlore.dev>
In-Reply-To: <67680.patch.11ec70c0ff30@nixpkgs.nixlore.dev>
References: <67680@nixpkgs.nixlore.dev> <67680.patch.11ec70c0ff30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67680#discussion_r319408689
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra-cli/default.nix b/pkgs/development/tools/misc/hydra-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgconfig
> +    openssl
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A client for the Hydra CI";
> +    homepage = https://github.com/nlewo/hydra-cli;

Please use quotes for the homepage.
