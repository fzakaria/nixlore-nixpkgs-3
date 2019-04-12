From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Fri, 12 Apr 2019 12:02:28 +0000
Message-ID: <57870.rc274875490@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r274875490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "AlisterH";
> +    repo = "gwc";
> +    rev = "eade82cf01270421973f955d82b91db479c58dbd";
> +    sha256 = "1argcaaank7ds16r4f9w193897pwg6y5yw5pd3jm2xkxhblkz6pd";
> +  };
> +
> +  nativeBuildInputs = [
> +    gnumake

Make should be always available, or does this need GNU variant specifically? It should probably be commented in that case.
