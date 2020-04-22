From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: 2.2 -> 2.3
Date: Wed, 22 Apr 2020 10:03:23 +0000
Message-ID: <85755.rc412847257@nixpkgs.nixlore.dev>
In-Reply-To: <85755.patch.84ff95a95ac7@nixpkgs.nixlore.dev>
References: <85755@nixpkgs.nixlore.dev> <85755.patch.84ff95a95ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85755#discussion_r412847257
X-GitHub-Login: Mic92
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

No hash change?
