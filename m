From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigen: init at 2.2.1
Date: Sun, 09 Jul 2017 21:36:32 +0000
Message-ID: <27266.rc126316007@nixpkgs.nixlore.dev>
In-Reply-To: <27266.rc126315657@nixpkgs.nixlore.dev>
References: <27266@nixpkgs.nixlore.dev> <27266.rc126315657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27266#discussion_r126316007
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/antigen/default.nix b/pkgs/shells/antigen/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.2.1";
> +  name = "antigen";
> +
> +  src = fetchurl {
> +    url = "git.io/antigen";

There are releases, I can fetch file from there. Or clone a repo and build it
