From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Wed, 18 Jul 2018 17:19:17 +0000
Message-ID: <42679.rc203461761@nixpkgs.nixlore.dev>
In-Reply-To: <42679.rc202985641@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.rc202985641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r203461761
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  version = "0.6.2b";
> +
> +  src = fetchFromGitHub {
> +    owner = "VCVRack";
> +    repo = "Rack";
> +    rev = "v${version}";
> +    sha256 = "0mn33aiafvqvds4hf9hywsr6f6y8y25g9vnjksf3cavxvnszy47y";
> +  };

I wasn't sure which way was better. I changed it back.
