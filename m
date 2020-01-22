From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: init at unstable-2020-01-19
Date: Wed, 22 Jan 2020 21:52:29 +0000
Message-ID: <78039.rc369824056@nixpkgs.nixlore.dev>
In-Reply-To: <78039.rc369438997@nixpkgs.nixlore.dev>
References: <78039@nixpkgs.nixlore.dev> <78039.rc369438997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78039#discussion_r369824056
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DSFIZZ_TESTS=ON"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sfztools/sfizz;

Done, and took the opportunity to upgrade.
