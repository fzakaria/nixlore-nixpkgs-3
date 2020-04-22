From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: 2.2 -> 2.3
Date: Wed, 22 Apr 2020 10:11:42 +0000
Message-ID: <85755.rc412852962@nixpkgs.nixlore.dev>
In-Reply-To: <85755.rc412847257@nixpkgs.nixlore.dev>
References: <85755@nixpkgs.nixlore.dev> <85755.rc412847257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85755#discussion_r412852962
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -16,7 +16,7 @@ let
>      src = fetchFromGitHub {
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
> -      rev = "refs/tags/v${version}";
> +      rev = "v${version}";
>        sha256 = "03fjl5hy1bqlya6fg553bqz7jrvilzrzpbs87cv6jd04v8qrvry8";

Addressed in 84ff95a95ac7992f4adef5af173d017bed8acfdc
