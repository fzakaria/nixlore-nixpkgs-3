From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{_4,-full}: 4.2.2 -> 4.2.3, ffmpeg_2_8: 2.8.15 -> 2.8.16
Date: Wed, 27 May 2020 02:49:53 +0000
Message-ID: <88561.rc430828203@nixpkgs.nixlore.dev>
In-Reply-To: <88561.patch.f7c914e96e2f@nixpkgs.nixlore.dev>
References: <88561@nixpkgs.nixlore.dev> <88561.patch.f7c914e96e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88561#discussion_r430828203
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -239,11 +239,11 @@ assert opensslExtlib -> gnutls == null && openssl != null && nonfreeLicensing;
> [...]
>    pname = "ffmpeg-full";
> -  version = "4.2.2";
> +  version = "4.2.3";
>  
>    src = fetchurl {
> -    url = "https://www.ffmpeg.org/releases/ffmpeg-${version}.tar.xz";
> -    sha256 = "176jn1lcdf0gk7sa5l2mv0faqp5dsqdhx1gqcrgymqhfmdal4xfb";
> +    url = "https://www.ffmpeg.org/releases/ffmpeg-${version}.tar.bz2";

just curious, why did you change it to `bz2`?
