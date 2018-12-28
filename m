From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Couple of media conteiner descriptions
Date: Fri, 28 Dec 2018 15:52:32 +0000
Message-ID: <53012.rc244349876@nixpkgs.nixlore.dev>
In-Reply-To: <53012.rc244337183@nixpkgs.nixlore.dev>
References: <53012@nixpkgs.nixlore.dev> <53012.rc244337183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53012#discussion_r244349876
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmkv/default.nix b/pkgs/development/libraries/libmkv/default.nix
> @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
>    preConfigure = "sh bootstrap.sh";
>  
>    meta = {
> +    description = "A stalled alternative lightweight Matroska muxer written for HandBrake";

I am trying to determine term once and for all.

Since we maintain unmaintained library, and this is the main chunk of work NixOS does - this term seems misleading.
"Unmaintained library, provides functions to read, create, and modify mp4 files"
Strange use of words. After all it was maintained in the main project, and it is maintained here.

"No longer maintained library...".
"Library no longer maintained upstream" points to the right direction.
"No longer developed" seems to point to the state more directly.
Well, "fossilized" may be right after all.
"Abandoned" seems like the most versatile scary term.
Also probably word "project" would direct to the central point.
"Abandonware" is the right term, but its meaning is grabbed to relate to proprietary software. If abandonware is GPL, that also means no one can press charges.

I would probably settle for "Adandoned", but I myself would start to use term "Abandonware" for all licenses, and propose to anyone to use this term.
