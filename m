From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Thu, 02 Apr 2020 16:58:58 +0000
Message-ID: <84073.rc402466877@nixpkgs.nixlore.dev>
In-Reply-To: <84073.patch.cf70c86d072c@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev> <84073.patch.cf70c86d072c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#discussion_r402466877
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextdns/default.nix b/pkgs/applications/networking/nextdns/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "nextdns";
> +  version = "1.4.36";
> +
> +  goPackagePath = "github.com/nextdns/nextdns";
> +

buildGoModule doesn't use goPackagePath
```suggestion
```
