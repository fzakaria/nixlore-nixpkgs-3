From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendune: init at 0.9
Date: Sun, 03 Jun 2018 16:14:27 +0000
Message-ID: <41415.rc192594939@nixpkgs.nixlore.dev>
In-Reply-To: <41415.patch.7cf5a17ee912@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev> <41415.patch.7cf5a17ee912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415#discussion_r192594939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/opendune/default.nix b/pkgs/games/opendune/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "opendune-${version}";
> +  version = "0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenDUNE";
> +    repo = "OpenDUNE";
> +    rev = "af3f3239eca1073ac9d621286014fba282c1dc5a";

You can use `rev = version` here.
