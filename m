From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 16:01:29 +0000
Message-ID: <51230.rc237548095@nixpkgs.nixlore.dev>
In-Reply-To: <51230.patch.d09bfbf0b0b4@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev> <51230.patch.d09bfbf0b0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#discussion_r237548095
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    pytest tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Microframework";

_Short description, they said._ :p

Maybe "`Python Serverless Microframework for AWS`" would give more information. ^^
