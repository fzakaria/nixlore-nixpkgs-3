From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubico-pam: init, nixos integration
Date: Sun, 31 Mar 2019 02:44:30 +0000
Message-ID: <58603.rc270647997@nixpkgs.nixlore.dev>
In-Reply-To: <58603.patch.09702822d6c7@nixpkgs.nixlore.dev>
References: <58603@nixpkgs.nixlore.dev> <58603.patch.09702822d6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58603#discussion_r270647997
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libykclient/default.nix b/pkgs/development/libraries/libykclient/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, help2man, curl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libykclient";
> +  version = "2019-03-18";

```suggestion
  version = "unstable-2019-03-18";
```
