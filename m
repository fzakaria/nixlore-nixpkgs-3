From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Thu, 04 Apr 2019 15:57:28 +0000
Message-ID: <58632.rc272250449@nixpkgs.nixlore.dev>
In-Reply-To: <58632.patch.72c24b18e97f@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev> <58632.patch.72c24b18e97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#discussion_r272250449
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
> @@ -1,18 +1,30 @@
> [...]
> -  version = "1.8.9";
> +  version = "1.9.1";
>  
>    propagatedBuildInputs = [ six ];
>  
> -  buildInputs = [ EditorConfig pytest ];
> +  buildInputs = [ EditorConfig ];
> +  checkInputys = [ pytest ];

```suggestion
  checkInputs = [ pytest ];
```
