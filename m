From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Couple of media conteiner descriptions
Date: Fri, 28 Dec 2018 15:08:11 +0000
Message-ID: <53012.rc244340756@nixpkgs.nixlore.dev>
In-Reply-To: <53012.rc244337183@nixpkgs.nixlore.dev>
References: <53012@nixpkgs.nixlore.dev> <53012.rc244337183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53012#discussion_r244340756
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmkv/default.nix b/pkgs/development/libraries/libmkv/default.nix
> @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
>    preConfigure = "sh bootstrap.sh";
>  
>    meta = {
> +    description = "A stalled alternative lightweight Matroska muxer written for HandBrake";

I think "unmaintained" gets the point across. Arguably, unmaintained media libraries should have a stronger warning (such as being marked insecure), given that they're likely to parse potentially malicious data, but that's strictly irrelevant to this PR.
