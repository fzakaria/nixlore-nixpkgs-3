From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains-ng: init at 4.14
Date: Mon, 18 Jan 2021 11:43:29 +0000
Message-ID: <67688.rc559507924@nixpkgs.nixlore.dev>
In-Reply-To: <67688.patch.07eddf45ac00@nixpkgs.nixlore.dev>
References: <67688@nixpkgs.nixlore.dev> <67688.patch.07eddf45ac00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67688#discussion_r559507924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "proxychains-ng";
> +  version = "4.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "rofl0r";
> +    repo = "proxychains-ng";
> +    rev = "e895fb713ac1c1e92ee0795645f220573181c6fb";

Please track a tag.
