From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Mon, 18 Mar 2019 23:28:32 +0000
Message-ID: <57870.rc266680658@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r266680658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.22-01";
> +  src = fetchFromGitHub {
> +    owner = "AlisterH";
> +    repo = "gwc";
> +    rev = "eade82cf01270421973f955d82b91db479c58dbd";
> +    sha256 = "1argcaaank7ds16r4f9w193897pwg6y5yw5pd3jm2xkxhblkz6pd";
> +  };
> +  nativeBuildInputs = [ gnumake pkgconfig autoconf automake ];

```suggestion
  nativeBuildInputs = [ 
    gnumake
    pkgconfig
    autoconf
    automake
  ];
```

Please format other lists in this way.
