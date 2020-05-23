From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciao: init at 1.19.0
Date: Sat, 23 May 2020 21:03:40 +0000
Message-ID: <85986.rc429578192@nixpkgs.nixlore.dev>
In-Reply-To: <85986.rc428143458@nixpkgs.nixlore.dev>
References: <85986@nixpkgs.nixlore.dev> <85986.rc428143458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85986#discussion_r429578192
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

If you'd like to leave info for future packaging, a comment would be the appropriate way. That doesn't really feel warranted, though. I'd prefer consistency with other packages.
