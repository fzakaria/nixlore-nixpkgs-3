From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Sat, 27 Jul 2019 02:02:34 +0000
Message-ID: <65432.rc307949158@nixpkgs.nixlore.dev>
In-Reply-To: <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev> <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#discussion_r307949158
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18925,6 +18925,8 @@ in
>  
>    kubectl = callPackage ../applications/networking/cluster/kubectl { };
>  
> +  kubernetes-k9s = callPackage ../applications/networking/cluster/k9s { };

```suggestion
  k9s = callPackage ../applications/networking/cluster/k9s { };
```
