From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3mux: init at 0.2.0
Date: Mon, 13 Apr 2020 22:13:59 +0000
Message-ID: <85141.rc407751532@nixpkgs.nixlore.dev>
In-Reply-To: <85141.rc407749160@nixpkgs.nixlore.dev>
References: <85141@nixpkgs.nixlore.dev> <85141.rc407749160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85141#discussion_r407751532
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -504,6 +504,8 @@ in
>  
>    _3llo = callPackage ../tools/misc/3llo { };
>  
> +  _3mux = callPackage ../tools/misc/3mux { };

This does not evaluate:
```
error: syntax error, unexpected INT, at /home/ajanse/nixpkgs/pkgs/top-level/all-packages.nix:507:3
```
