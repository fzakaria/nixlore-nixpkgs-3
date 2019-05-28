From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abbaye-des-morts: init at 2.0.1
Date: Tue, 28 May 2019 06:34:44 +0000
Message-ID: <62124.rc287947373@nixpkgs.nixlore.dev>
In-Reply-To: <62124.rc287864222@nixpkgs.nixlore.dev>
References: <62124@nixpkgs.nixlore.dev> <62124.rc287864222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62124#discussion_r287947373
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abbaye-des-morts/default.nix b/pkgs/games/abbaye-des-morts/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" "DESTDIR=" ];
> +
> +  preInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +  '';
> +
> +  meta = with stdenv.lib; {

thank
