From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: 1.0.0-alpha.42 -> 1.0.106
Date: Mon, 18 Jan 2021 11:23:01 +0000
Message-ID: <85212.rc559496684@nixpkgs.nixlore.dev>
In-Reply-To: <85212.patch.98bd624a7343@nixpkgs.nixlore.dev>
References: <85212@nixpkgs.nixlore.dev> <85212.patch.98bd624a7343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85212#discussion_r559496684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminus/default.nix b/pkgs/applications/misc/terminus/default.nix
> @@ -28,16 +88,22 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "A terminal for a more modern age";
> -    homepage    = "https://eugeny.github.io/terminus/";
> -    maintainers = with maintainers; [ jlesquembre ];
> -    license     = licenses.mit;
> -    platforms   = [ "x86_64-linux" ];
> +    homepage = "https://eugeny.github.io/terminus/";
> +    maintainers = with maintainers; [];

Please add yourself back as a maintainer.
