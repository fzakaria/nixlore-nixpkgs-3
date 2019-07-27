From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Sat, 27 Jul 2019 02:02:18 +0000
Message-ID: <65432.rc307949152@nixpkgs.nixlore.dev>
In-Reply-To: <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev> <65432.patch.ab362a2bb151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#discussion_r307949152
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "kubernetes-k9s";

```suggestion
  pname = "k9s";
```
