From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dolphinEmuMaster: Enable Darwin building
Date: Mon, 13 Nov 2017 18:12:06 +0000
Message-ID: <31546.rc150620275@nixpkgs.nixlore.dev>
In-Reply-To: <31546.patch.4854717aaa10@nixpkgs.nixlore.dev>
References: <31546@nixpkgs.nixlore.dev> <31546.patch.4854717aaa10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31546#discussion_r150620275
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, fetchFromGitHub
> +, common
> +}:
> +
> +common.overrideDerivation (super : rec {

not sure about using overrideDerivation in of nixpkgs
