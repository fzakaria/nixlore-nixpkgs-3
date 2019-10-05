From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fileshare: init at 0.2.4
Date: Sat, 05 Oct 2019 20:33:04 +0000
Message-ID: <70416.rc331760928@nixpkgs.nixlore.dev>
In-Reply-To: <70416.rc331760463@nixpkgs.nixlore.dev>
References: <70416@nixpkgs.nixlore.dev> <70416.rc331760463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70416#discussion_r331760928
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fileshare/default.nix b/pkgs/servers/fileshare/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/release/fileshare $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A small HTTP Server for quickly sharing files over the network.";

Fixed
