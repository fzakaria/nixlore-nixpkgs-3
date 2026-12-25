From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: rename to hhd
Date: Fri, 25 Dec 2026 21:01:50 +0000
Message-ID: <607314.rc5057121184@nixpkgs.nixlore.dev>
In-Reply-To: <607314.patch.8d9a8b8661c8@nixpkgs.nixlore.dev>
References: <607314@nixpkgs.nixlore.dev> <607314.patch.8d9a8b8661c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607314#discussion_r5057121184
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225210150.IVNnQM2Gxwqy_DIHD0XiaNuczNjkG98qPZrH4iX4N-8@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1279,6 +1278,7 @@ mapAliases {
>    gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
>    hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
>    hamsket = throw "hamsket is no longer actively maintained by upstream"; # Added 2026-10-26
> +  handheld-daemon = throw "handheld-daemon has been renamed to 'hhd'"; # Added 2026-12-25

```suggestion
  handheld-daemon = warnAlias "handheld-daemon has been renamed to 'hhd'" handheld-daemon; # Added 2026-12-25
```
