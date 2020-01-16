From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli-ng: init at 2.2.0
Date: Thu, 16 Jan 2020 23:00:43 +0000
Message-ID: <77407.rc367693849@nixpkgs.nixlore.dev>
In-Reply-To: <77407.patch.b45c4d2d88c9@nixpkgs.nixlore.dev>
References: <77407@nixpkgs.nixlore.dev> <77407.patch.b45c4d2d88c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77407#discussion_r367693849
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli-ng/default.nix b/pkgs/applications/networking/protonvpn-cli-ng/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub, python, python3Packages, openvpn, dialog }:
> +
> +with stdenv.lib;

I think this is superfluous, because you only need it where you do it also at `meta`
```suggestion
```
