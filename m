From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndk-pkgs: Fix cc-wrapper flags
Date: Tue, 02 Apr 2019 18:04:00 +0000
Message-ID: <58828.rc271430202@nixpkgs.nixlore.dev>
In-Reply-To: <58828.patch.7afd5e3e7a1a@nixpkgs.nixlore.dev>
References: <58828@nixpkgs.nixlore.dev> <58828.patch.7afd5e3e7a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58828#discussion_r271430202
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -268,7 +267,6 @@ rec {
>      name = "armeabi-v7a";
>      gcc = {
>        arch = "armv7-a";
> -      float = "hard";

mfloat in androidndk-pkgs should be removed as well.
