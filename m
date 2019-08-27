From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Tue, 27 Aug 2019 16:22:34 +0000
Message-ID: <60386.rc318175127@nixpkgs.nixlore.dev>
In-Reply-To: <60386.patch.463faedb4d6b@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev> <60386.patch.463faedb4d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#discussion_r318175127
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
> @@ -1,21 +1,17 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    name = "echoip-${version}";

```suggestion
  pname = "echoip";
```
