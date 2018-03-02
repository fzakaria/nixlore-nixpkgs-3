From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 20:34:55 +0000
Message-ID: <36122.rc171956023@nixpkgs.nixlore.dev>
In-Reply-To: <36122.r100903515@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.r100903515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171956023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eduvpn";
> +    repo = "python-${pname}";
> +    rev = "${version}";
> +    sha256 = "1lw6ip2d511ppfl40bfnqadbmjw73ml5m2fabrv6h778icv29nkg";
> +  };
> +
> +  patchPhase = ''

`prePatch`
