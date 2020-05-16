From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sat, 16 May 2020 20:35:38 +0000
Message-ID: <87887.rc426188907@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426058136@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426058136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426188907
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ cmake  ];
> +  buildInputs = [ cryptopp qtbase ];
> +  depsBuildBuild = [ pkg-config  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "97c7aabfe618c174da5b2ab3bf62e828e3d1798f";

Fixed with https://github.com/NixOS/nixpkgs/pull/87887/commits/19bbc47413c4ea496b0ab19d34c4ebf537da0ba2 : moved from latest commit to 0.9.3 tag
