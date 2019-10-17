From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Thu, 17 Oct 2019 00:05:56 +0000
Message-ID: <71263.rc335761357@nixpkgs.nixlore.dev>
In-Reply-To: <71263.patch.879c198a5bbf@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.patch.879c198a5bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r335761357
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1878,6 +1878,8 @@ in {
>  
>    kafka-python = callPackage ../development/python-modules/kafka-python {};
>  
> +  confuse = callPackage ../development/python-modules/confuse/default.nix {};

defaults to default.nix, just need the directory
```suggestion
  confuse = callPackage ../development/python-modules/confuse {};
```
