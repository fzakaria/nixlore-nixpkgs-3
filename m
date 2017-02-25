From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] diamond: init at 0.8.36
Date: Sat, 25 Feb 2017 07:21:00 +0000
Message-ID: <23111.rc103073502@nixpkgs.nixlore.dev>
In-Reply-To: <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev> <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111#discussion_r103073502
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +	"Fast and sensitive protein alignment using DIAMOND", 
> +	Nature Methods 12, 59-60 (2015).
> +    '';
> +    homepage = https://github.com/bbuchfink/diamond;
> +    license = {
> +    			fullName = "University of Tuebingen, Benjamin Buchfink";
> +    			url = https://raw.githubusercontent.com/bbuchfink/diamond/master/src/COPYING;
> +  			  };

Indent 2 spaces right.
