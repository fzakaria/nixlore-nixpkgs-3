From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 21:09:48 +0000
Message-ID: <600199.rc4879267572@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879267572
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210948.kKSwPADHplyFtHVjFUIhLJ-qbdI86G0f5yrH9FDDMrE@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    description = "A flexible framework for solving PDEs with modern spectral methods";
> +    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
> +    homepage = "https://dedalus-project.github.io/";
> +    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ charps ];
> +  };
> +}

Look: I would have been open to further discussion regarding `downloadPage`. However, since you refuse to include `finalAttrs`—which is standard practice—and tried to mess with me over every single empty line (even though I had explicitly pointed them out using code snippets), you are now going to create a `meta.downloadPage` instead. Now it's a requirenment. Just like the other stuff I’ve marked.
