From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3mux: init at 0.2.0
Date: Mon, 13 Apr 2020 22:07:52 +0000
Message-ID: <85141.rc407749160@nixpkgs.nixlore.dev>
In-Reply-To: <85141.patch.d196b90e446b@nixpkgs.nixlore.dev>
References: <85141@nixpkgs.nixlore.dev> <85141.patch.d196b90e446b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85141#discussion_r407749160
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -504,6 +504,8 @@ in
>  
>    _3llo = callPackage ../tools/misc/3llo { };
>  
> +  _3mux = callPackage ../tools/misc/3mux { };

```suggestion
  3mux = callPackage ../tools/misc/3mux { };
```
