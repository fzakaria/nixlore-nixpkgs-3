From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yoda: 1.6.5 -> 1.6.6, provide version with ROOT
Date: Mon, 03 Apr 2017 07:38:27 +0000
Message-ID: <24583.rc109354837@nixpkgs.nixlore.dev>
In-Reply-To: <24583.patch.31a0f9378398@nixpkgs.nixlore.dev>
References: <24583@nixpkgs.nixlore.dev> <24583.patch.31a0f9378398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24583#discussion_r109354837
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,17 +1,17 @@
> [...]
> -    sha256 = "1i8lmj63cd3qnxl9k2cb1abap2pirhx7ffinm834wbpy9iszwxql";
> +    sha256 = "088xx4q6b03bnj6xg5189m8wsznhal8aj3jk40sbj24idm4jl5yg";
>    };
>  
>    pythonPath = []; # python wrapper support
>  
> -  buildInputs = with python2Packages; [ python numpy matplotlib makeWrapper ];
> +  buildInputs = with python2Packages; [ python numpy matplotlib root makeWrapper ];

What is the disadvantage of having this enabled by default?
