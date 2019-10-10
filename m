From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Thu, 10 Oct 2019 13:12:59 +0000
Message-ID: <70885.rc333510641@nixpkgs.nixlore.dev>
In-Reply-To: <70885.rc333409146@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.rc333409146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r333510641
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "srt-to-vtt-cl";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nwoltman";
> +    repo = "srt-to-vtt-cl";
> +    rev = "ce3d0776906eb847c129d99a85077b5082f74724";

I realized that version 1.2.0 is broken and not updated with the master branch. So i will keep version to `ce3d0776906eb847c129d99a85077b5082f74724` and change version name to commit date `2019-01-03`
