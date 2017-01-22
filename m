From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hubicfuse: 2.1.0 -> 3.0.0
Date: Sun, 22 Jan 2017 22:03:55 +0000
Message-ID: <22037.rc97235527@nixpkgs.nixlore.dev>
In-Reply-To: <22037.patch.11f878a0e548@nixpkgs.nixlore.dev>
References: <22037@nixpkgs.nixlore.dev> <22037.patch.11f878a0e548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22037#discussion_r97235527
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hubicfuse/default.nix b/pkgs/tools/filesystems/hubicfuse/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.1.0";
>  
>    src = fetchurl {

`fetchFromGitHub` would be preferred here.
