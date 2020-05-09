From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sat, 09 May 2020 13:03:04 +0000
Message-ID: <87383.rc422493403@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc422492429@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc422492429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r422493403
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dstask";
> +  version = "0.17";
> +
> +  src = fetchurl {
> +    url = "https://github.com/naggie/dstask/releases/download/${version}/dstask-linux-amd64";

Thank you for the feedback. Is this latest commit doing it correctly? https://github.com/NixOS/nixpkgs/pull/87383/commits/586ae5a10cd8b79f2c406a3e36c5ff2cacd91ffe
