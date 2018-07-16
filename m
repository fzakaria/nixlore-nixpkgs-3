From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Mon, 16 Jul 2018 12:10:45 +0000
Message-ID: <42679.rc202659542@nixpkgs.nixlore.dev>
In-Reply-To: <42679.rc200816089@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.rc200816089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r202659542
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "VCVRack";
> +    repo = "Rack";
> +    # Because fetchSubmodules doesn't seem to work with tags we specify the
> +    # revision instead
> +    rev = "c6be92e5054e0aa8c4942ee7a1f0c67975fc141e";
> +    sha256 = "02cm37hxyklyacjnj1ay067cm6h975xydiwij8lw6ml9sfbk33g5";
> +    fetchSubmodules = true;

I have changed that in the latest version
