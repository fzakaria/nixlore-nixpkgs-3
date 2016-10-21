From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fastjet, hepmc, yoda, rivet, lhapdf, herwig, pythia, sacrifice, nlojet++
Date: Fri, 21 Oct 2016 11:30:05 +0000
Message-ID: <19666.rc84463387@nixpkgs.nixlore.dev>
In-Reply-To: <19666.rc84362326@nixpkgs.nixlore.dev>
References: <19666@nixpkgs.nixlore.dev> <19666.rc84362326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666#discussion_r84463387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastjet/default.nix b/pkgs/development/libraries/physics/fastjet/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A software package for jet finding in pp and e+e− collisions";
> +    license     = stdenv.lib.licenses.gpl2;
> +    homepage    = http://fastjet.fr/;
> +    platforms   = stdenv.lib.platforms.unix;

@veprbl yes, you get notifications from hydra and people could ask you in case they need to update the patches or something.
