From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 22:57:51 +0000
Message-ID: <36122.rc171984595@nixpkgs.nixlore.dev>
In-Reply-To: <36122@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171984595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "eduvpn-client";
> +  version = "1.0rc11";
> +
> +  src = fetchFromGitHub {
> +    owner = "eduvpn";
> +    repo = "python-${pname}";
> +    rev = "${version}";

`rev = version;`
