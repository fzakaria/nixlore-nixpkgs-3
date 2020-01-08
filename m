From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrsh: init at 2020-01-08
Date: Wed, 08 Jan 2020 11:30:29 +0000
Message-ID: <77307.rc364186413@nixpkgs.nixlore.dev>
In-Reply-To: <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
References: <77307@nixpkgs.nixlore.dev> <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77307#discussion_r364186413
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, meson, ninja, pkgconfig, readline }:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "mrsh";
> +  version = "ef21854fc9ce172fb1f7f580b19a89d030d67c65";

Consider keeping a visible `version` as the date of the snapshot...

```suggestion
  version = "2020-01-08";
```
