From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Thu, 04 Apr 2019 19:11:03 +0000
Message-ID: <58632.rc272326044@nixpkgs.nixlore.dev>
In-Reply-To: <58632.rc270866835@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev> <58632.rc270866835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#discussion_r272326044
X-GitHub-Login: dotlambda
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

@apeyroux Why was this marked as resolved? EditorConfig is still not in propagatedBuildInputs.
