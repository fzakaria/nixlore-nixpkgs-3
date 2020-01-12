From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Sun, 12 Jan 2020 04:42:57 +0000
Message-ID: <74091.rc365557402@nixpkgs.nixlore.dev>
In-Reply-To: <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r365557402
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15173,6 +15173,8 @@ in
>  
>    miniHttpd = callPackage ../servers/http/mini-httpd {};
>  
> +  mlflow-server = callPackage ../servers/mlflow-server { };

```suggestion
  mlflow-server = callPackage ../servers/mlflow-server { python = python3; };
```
