From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Thu, 18 Jul 2019 03:12:25 +0000
Message-ID: <64565.rc304719257@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc304711950@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc304711950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r304719257
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kjv";
> +  version = "20190311";
> +
> +  src = fetchFromGitHub {
> +    owner = "LukeSmithxyz";

why they didn't do a PR to merge it back in, idk
