From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine bump (5.0)
Date: Thu, 23 Jan 2020 00:07:16 +0000
Message-ID: <78246.rc369872833@nixpkgs.nixlore.dev>
In-Reply-To: <78246.patch.58bd46609913@nixpkgs.nixlore.dev>
References: <78246@nixpkgs.nixlore.dev> <78246.patch.58bd46609913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78246#discussion_r369872833
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -39,9 +39,9 @@ in rec {
>  
>    unstable = fetchurl rec {
>      # NOTE: Don't forget to change the SHA256 for staging as well.

it looks like you didn't change the hash to staging
