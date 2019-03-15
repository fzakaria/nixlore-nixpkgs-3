From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: init at 2019-03-12
Date: Fri, 15 Mar 2019 14:36:26 +0000
Message-ID: <57576.rc266007869@nixpkgs.nixlore.dev>
In-Reply-To: <57576.rc265836115@nixpkgs.nixlore.dev>
References: <57576@nixpkgs.nixlore.dev> <57576.rc265836115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57576#discussion_r266007869
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/odyssey/default.nix b/pkgs/tools/misc/odyssey/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, cmake, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "odyssey";
> +  version = "2019-03-12";

Fixed. I didn't know about this, thanks!
