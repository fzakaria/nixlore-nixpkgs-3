From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Sun, 22 Apr 2018 08:44:14 +0000
Message-ID: <38906.rc183229573@nixpkgs.nixlore.dev>
In-Reply-To: <38906.rc183225808@nixpkgs.nixlore.dev>
References: <38906@nixpkgs.nixlore.dev> <38906.rc183225808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38906#discussion_r183229573
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -4,11 +4,11 @@
>  stdenv.mkDerivation rec {
>    pname = "tribler";
>    name = "${pname}-${version}";

Done, we still need to have a separate version for the download url, although we should probably replace fetchurl with fetchFromGithub.
