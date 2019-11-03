From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass-keepassotpkeyprov: init at 2.6
Date: Sun, 03 Nov 2019 12:25:25 +0000
Message-ID: <57786.rc341848939@nixpkgs.nixlore.dev>
In-Reply-To: <57786.rc341819138@nixpkgs.nixlore.dev>
References: <57786@nixpkgs.nixlore.dev> <57786.rc341819138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57786#discussion_r341848939
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/keepassotpkeyprov/default.nix b/pkgs/applications/misc/keepass-plugins/keepassotpkeyprov/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildEnv, fetchzip, mono }:
> +
> +let
> +  version = "2.6";
> +  drv = stdenv.mkDerivation {
> +    name = "keepassotpkeyprov-${version}";

done, renamed the folder as well.
