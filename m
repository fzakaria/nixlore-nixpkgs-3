From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termplay: 2.0.4 -> 2.0.6
Date: Tue, 07 Jan 2020 17:21:28 +0000
Message-ID: <77207.rc363858690@nixpkgs.nixlore.dev>
In-Reply-To: <77207.patch.089c734c386c@nixpkgs.nixlore.dev>
References: <77207@nixpkgs.nixlore.dev> <77207.patch.089c734c386c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77207#discussion_r363858690
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/termplay/default.nix b/pkgs/tools/misc/termplay/default.nix
> @@ -1,18 +1,19 @@
>  { rustPlatform, fetchFromGitHub, lib, makeWrapper, gst_all_1, libsixel }:
> +
>  rustPlatform.buildRustPackage rec {
>    pname = "termplay";
> -  version = "2.0.4";
> +  version = "2.0.6";

🙋‍♂ It appears the version name is invalid, it should be `v2.0.6` (source:
https://github.com/jD91mZM2/termplay/releases/tag/v2.0.6)
