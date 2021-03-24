From: "StevenBlack" <StevenBlack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Wed, 24 Mar 2021 14:15:17 +0000
Message-ID: <80113.rc600517255@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc599192774@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc599192774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r600517255
X-GitHub-Login: StevenBlack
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

Thanks @pasqui23.

Another observation.  The latest release of hosts is [3.5.2](https://github.com/StevenBlack/hosts/releases/tag/3.5.2).  Release [2.5.52](https://github.com/StevenBlack/hosts/releases/tag/2.5.52), referenced here, is from Feb 9, 2020.  More than a year ago.  We release between 1 and 3 times per week, depending on what comes in.

Am I missing context here?
