From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbed-cli: init at 1.8.3
Date: Mon, 14 Jan 2019 16:12:48 +0000
Message-ID: <53954.rc247554624@nixpkgs.nixlore.dev>
In-Reply-To: <53954.patch.a2fb8985efb7@nixpkgs.nixlore.dev>
References: <53954@nixpkgs.nixlore.dev> <53954.patch.a2fb8985efb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53954#discussion_r247554624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11619,6 +11619,8 @@ in
>  
>    matio = callPackage ../development/libraries/matio { };
>  
> +  mbed-cli = callPackage ../development/tools/mbed-cli {  };

```suggestion
  mbed-cli = callPackage ../development/tools/mbed-cli { };
```
