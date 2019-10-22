From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshping: init at 0.1.4
Date: Tue, 22 Oct 2019 06:46:06 +0000
Message-ID: <71019.rc337349349@nixpkgs.nixlore.dev>
In-Reply-To: <71019.rc335662120@nixpkgs.nixlore.dev>
References: <71019@nixpkgs.nixlore.dev> <71019.rc335662120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71019#discussion_r337349349
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sshping/default.nix b/pkgs/tools/networking/sshping/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "sshping";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "spook";
> +    repo = "sshping";

Not sure it would be clearer.
