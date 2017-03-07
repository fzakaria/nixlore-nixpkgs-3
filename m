From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat termdown at 1.11.0
Date: Tue, 07 Mar 2017 09:11:18 +0000
Message-ID: <23403.rc104619500@nixpkgs.nixlore.dev>
In-Reply-To: <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
References: <23403@nixpkgs.nixlore.dev> <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23403#discussion_r104619500
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      repo   = "termdown";
> +      owner  = "trehn";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil click pyfiglet ];
> +
> +  meta = with stdenv.lib; {
> +     description     = "Starts a countdown to or from TIMESPEC";

indentation
