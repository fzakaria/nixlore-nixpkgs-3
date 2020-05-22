From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Fri, 22 May 2020 18:39:31 +0000
Message-ID: <87028.rc429399925@nixpkgs.nixlore.dev>
In-Reply-To: <87028.rc429201266@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.rc429201266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r429399925
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Stabyourself";
> +    repo = pname;

Great, thank you! :100: 

Merging, as a consequence :)
