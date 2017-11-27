From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drip: init at 0.2.4
Date: Mon, 27 Nov 2017 20:32:00 +0000
Message-ID: <32120.rc153314234@nixpkgs.nixlore.dev>
In-Reply-To: <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
References: <32120@nixpkgs.nixlore.dev> <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32120#discussion_r153314234
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drip/default.nix b/pkgs/development/tools/drip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "drip";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "flatland";

Not that I know anything about this particular package but is there a reason to use a fork that appears to be behind the parent repo?
