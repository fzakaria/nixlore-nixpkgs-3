From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Mon, 20 Jan 2020 20:21:10 +0000
Message-ID: <78131.rc368713482@nixpkgs.nixlore.dev>
In-Reply-To: <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev> <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#discussion_r368713482
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchFromGitHub, fetchurl, makeWrapper
> +, dtapi, curl, linuxHeaders }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tsduck";
> +  version = "3.18-1361";

The most current upstream release seems to be  version 3.19-1520, is there any reason why we should init this at an out-of-date version?
