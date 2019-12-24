From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.1.10 -> 1.1.13
Date: Tue, 24 Dec 2019 19:48:55 +0000
Message-ID: <76317.rc361218449@nixpkgs.nixlore.dev>
In-Reply-To: <76317.rc361191926@nixpkgs.nixlore.dev>
References: <76317@nixpkgs.nixlore.dev> <76317.rc361191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76317#discussion_r361218449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -154,6 +142,5 @@ stdenv.mkDerivation rec {
>        homepage = https://lsp-plug.in;
>        maintainers = with maintainers; [ magnetophon ];
>        license = licenses.gpl2;
> -      platforms = [ "x86_64-linux" ];

Does not seem to build on Darwin https://logs.nix.ci/?key=nixos/nixpkgs.76317&attempt_id=39ed18c1-8ad6-47d2-a68b-e16a5fecab6d
