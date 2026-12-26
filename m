From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: rename to hhd
Date: Sat, 26 Dec 2026 19:51:41 +0000
Message-ID: <607314.rc5062502676@nixpkgs.nixlore.dev>
In-Reply-To: <607314.rc5057494732@nixpkgs.nixlore.dev>
References: <607314@nixpkgs.nixlore.dev> <607314.rc5057494732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607314#discussion_r5062502676
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1279,6 +1278,7 @@ mapAliases {
>    gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
>    hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
>    hamsket = throw "hamsket is no longer actively maintained by upstream"; # Added 2026-10-26
> +  handheld-daemon = warnAlias "handheld-daemon has been renamed to 'hhd'"; # Added 2026-12-25

yep, there is a script to convert them
