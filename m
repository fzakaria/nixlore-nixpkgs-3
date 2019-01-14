From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: init at 1.1.2
Date: Mon, 14 Jan 2019 11:23:19 +0000
Message-ID: <52277.rc247456899@nixpkgs.nixlore.dev>
In-Reply-To: <52277.rc242166548@nixpkgs.nixlore.dev>
References: <52277@nixpkgs.nixlore.dev> <52277.rc242166548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52277#discussion_r247456899
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  name = "protonvpn-cli";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonVPN";
> +    repo = "protonvpn-cli";
> +    rev = "006066aafae7d2c5a242c1f1694e130c59569000";

Thank you for the review, I have applied the change now.
