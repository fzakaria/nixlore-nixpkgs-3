From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Wed, 22 Apr 2020 15:53:34 +0000
Message-ID: <83336.rc413104160@nixpkgs.nixlore.dev>
In-Reply-To: <83336.rc403383390@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.rc403383390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r413104160
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "fitnesstrax";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "luminescent-dreams";
> +    repo = "fitnesstrax";
> +    rev = "${name}-${version}";

done!
