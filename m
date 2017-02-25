From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] diamond: init at 0.8.36
Date: Sat, 25 Feb 2017 07:22:35 +0000
Message-ID: <23111.rc103073521@nixpkgs.nixlore.dev>
In-Reply-To: <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev> <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111#discussion_r103073521
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "092smzzjcg51n3x4h84k52ijpz9m40ri838j9k2i463ribc3c8rh";
> +  };
> +
> +  patches = [
> +  		./diamond-0.8.36.patch
> +  		];
> +  		
> +  sourceRoot = "diamond-0.8.36";

Are you sure this is necessary? This should be detected automatically.
