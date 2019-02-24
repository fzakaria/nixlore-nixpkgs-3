From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sun, 24 Feb 2019 18:40:39 +0000
Message-ID: <44911.rc259634291@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r259634291
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,21 @@
> +{stdenv, fetchFromGitHub, cmake} :
> +
> +stdenv.mkDerivation {
> +  name = "boxfort-0.0.1";

```suggestion
  pname = "boxfort";
  version = "unstable-2018-05-10";
```
