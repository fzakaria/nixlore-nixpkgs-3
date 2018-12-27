From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmfd: init at 1.1.3
Date: Thu, 27 Dec 2018 01:38:55 +0000
Message-ID: <52948.rc244068802@nixpkgs.nixlore.dev>
In-Reply-To: <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev> <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948#discussion_r244068802
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nmfd-${version}";

You can do

```suggestion
  pname = "nmfd";
```

nowadays
