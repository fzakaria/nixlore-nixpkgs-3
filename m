From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sun, 31 Mar 2019 14:41:17 +0000
Message-ID: <57943.rc270669579@nixpkgs.nixlore.dev>
In-Reply-To: <57943.rc270645029@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.rc270645029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270669579
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ir-standard-fonts";

I'll add a version:
`version= "unstable-2017-01-21";`
 and change name to pname like this:
https://github.com/NixOS/nixpkgs/pull/58128/files
Is it ok?
