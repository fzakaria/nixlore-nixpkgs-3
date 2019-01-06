From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 01:41:40 +0000
Message-ID: <53472.rc245493574@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.dd8b87d7b601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493574
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3802,6 +3802,8 @@ in {
>  
>    retry_decorator = callPackage ../development/python-modules/retry_decorator { };
>  
> +  Quamash = callPackage ../development/python-modules/quamash { };

```suggestion
  quamash = callPackage ../development/python-modules/quamash { };
```

We normalize attributes to https://www.python.org/dev/peps/pep-0503/#normalized-names
