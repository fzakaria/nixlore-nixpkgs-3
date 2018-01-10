From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Wed, 10 Jan 2018 10:37:33 +0000
Message-ID: <33675.rc160639936@nixpkgs.nixlore.dev>
In-Reply-To: <33675.patch.5f70c81d485f@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev> <33675.patch.5f70c81d485f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#discussion_r160639936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, fetchurl, python3Packages, git, nmap }:
> +
> +python3Packages.buildPythonApplication rec {
> +  name = "${pname}-${version}";

no name
