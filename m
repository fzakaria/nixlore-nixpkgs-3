From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Fri, 15 May 2020 21:36:50 +0000
Message-ID: <87887.rc426058258@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r412982162@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r412982162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426058258
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ cryptopp qtbase ];
> +  depsBuildBuild = [ pkg-config  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "97c7aabfe618c174da5b2ab3bf62e828e3d1798f";
> +    sha256 = "sha256:0nlhjkmr5a8ivpbk1hys6zkrbrbs1kghsimzfw9z59ymnk9k10ll";

you can skip the "sha256:" prefix
