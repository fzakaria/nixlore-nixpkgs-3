From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciao: init at 1.19.0
Date: Wed, 20 May 2020 16:23:15 +0000
Message-ID: <85986.rc428143458@nixpkgs.nixlore.dev>
In-Reply-To: <85986.patch.d6db081bdc2d@nixpkgs.nixlore.dev>
References: <85986@nixpkgs.nixlore.dev> <85986.patch.d6db081bdc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85986#discussion_r428143458
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ciao/default.nix b/pkgs/development/compilers/ciao/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ciao-lang";
> +    repo = "ciao";
> +    rev = "v${version}";
> +    sha256 = "03qzcb4ivgkiwdpw7a94dn74xqyxjwz5ilrr53rcblsh5ng299jp";
> +  };
> +
> +  buildInputs = [ ];

Why is this necessary? I'd expect `buildInputs` is empty by default? :thinking:
