From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] diamond: init at 0.8.36
Date: Sat, 25 Feb 2017 07:19:26 +0000
Message-ID: <23111.rc103073476@nixpkgs.nixlore.dev>
In-Reply-To: <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev> <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111#discussion_r103073476
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    longDescription = ''
> +    A sequence aligner for protein and translated DNA 
> +    searches and functions as a drop-in replacement for the NCBI BLAST 
> +    software tools. It is suitable for protein-protein search as well as 
> +    DNA-protein search on short reads and longer sequences including contigs 
> +    and assemblies, providing a speedup of BLAST ranging up to x20,000.
> +    
> +    DIAMOND is developed by Benjamin Buchfink. Feel free to contact him for support (Email Twitter).

Indent whole `longDescription` two spaces right.
