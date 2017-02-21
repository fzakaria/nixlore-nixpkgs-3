From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymol: init at 1.8.4
Date: Tue, 21 Feb 2017 04:49:02 +0000
Message-ID: <23007.rc102131915@nixpkgs.nixlore.dev>
In-Reply-To: <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
References: <23007@nixpkgs.nixlore.dev> <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23007#discussion_r102131915
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  
> +  installPhase = ''
> +    python setup.py install --home=$out
> +  '';
> +
> +  meta = {
> +    description = "Molecule editor and visualizer";
> +  };

Please include more information in the meta section. At least the license and the homepage should be present.
