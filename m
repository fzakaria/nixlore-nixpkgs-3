From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Tue, 23 Mar 2021 02:00:02 +0000
Message-ID: <80113.rc599192774@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r599192774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "StevenBlack-hosts";
> +  version = "2.5.52";
> +  src = fetchFromGitHub {
> +    owner = "StevenBlack";
> +    repo = "hosts";
> +    rev = version;
> +    sha256 ="01 rijzfmvwfcirz94h74bx15maqdn9m01g7q197nvzxmr1fk60yd";

Why is here a space?
