From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 4.4.24 -> 5.2.14
Date: Wed, 06 Nov 2019 01:44:23 +0000
Message-ID: <72858.rc342882871@nixpkgs.nixlore.dev>
In-Reply-To: <72858.rc342865609@nixpkgs.nixlore.dev>
References: <72858@nixpkgs.nixlore.dev> <72858.rc342865609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72858#discussion_r342882871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
> @@ -67,6 +67,7 @@ in stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "DisplayLink DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
> +    maintainers = with lib.maintainers; [ nshalman eyJhb abbradar peterhoeg ];

ah, interesting. sounds good
