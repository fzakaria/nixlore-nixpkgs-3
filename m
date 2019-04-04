From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Thu, 04 Apr 2019 19:56:51 +0000
Message-ID: <58632.rc272343518@nixpkgs.nixlore.dev>
In-Reply-To: <58632.rc270866835@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev> <58632.rc270866835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#discussion_r272343518
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
> @@ -2,17 +2,19 @@
> [...]
>    pname = "jsbeautifier";
> -  version = "1.8.9";
> +  version = "1.9.1";
>  
>    propagatedBuildInputs = [ six ];
>  
> -  buildInputs = [ EditorConfig pytest ];
> +  buildInputs = [ EditorConfig ];

sorry ...
