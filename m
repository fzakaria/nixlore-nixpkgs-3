From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: init at 1.32.8
Date: Tue, 02 Apr 2019 09:55:24 +0000
Message-ID: <57205.rc271221209@nixpkgs.nixlore.dev>
In-Reply-To: <57205.rc268384043@nixpkgs.nixlore.dev>
References: <57205@nixpkgs.nixlore.dev> <57205.rc268384043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57205#discussion_r271221209
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "omnisharp-roslyn-${version}";
> +  version = "1.32.8";
> +
> +  outputs = [ "out" ];

Indeed, it was unneeded.
