From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: init 9.0.0
Date: Tue, 25 Feb 2020 08:36:58 +0000
Message-ID: <80897.rc383726531@nixpkgs.nixlore.dev>
In-Reply-To: <80897.patch.3b9ae13d7718@nixpkgs.nixlore.dev>
References: <80897@nixpkgs.nixlore.dev> <80897.patch.3b9ae13d7718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80897#discussion_r383726531
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15349,6 +15349,8 @@ in
>  
>    jetty = callPackage ../servers/http/jetty { };
>  
> +  keycloak = callPackage ../servers/keycloak {};

```suggestion
  keycloak = callPackage ../servers/keycloak { };
```
