From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Sun, 03 Dec 2017 09:27:30 +0000
Message-ID: <31876.rc154518658@nixpkgs.nixlore.dev>
In-Reply-To: <31876.patch.fe9892dc562b@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev> <31876.patch.fe9892dc562b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#discussion_r154518658
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/jmol/default.nix b/pkgs/applications/science/chemistry/jmol/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    desktopName = "JMol";
> +    genericName = "Molecular Modeler";
> +    mimeType = "chemical/x-pdb;chemical/x-mdl-molfile;chemical/x-mol2;chemical/seq-aa-fasta;chemical/seq-na-fasta;chemical/x-xyz;chemical/x-mdl-sdf;";
> +    categories = "Graphics;Education;Science;Chemistry;";
> +  };
> +in
> +stdenv.mkDerivation {
> +  name = "jmol";

Please append a version number at the end of the name.
