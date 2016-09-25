From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 25 Sep 2016 11:43:06 +0000
Message-ID: <18868.rc80380198@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r80380198
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    desktopItem = makeDesktopItem {
> +      name = "Enpass";
> +      exec = "$out/bin/Enpass";
> +      #icon = "Enpass";
> +      comment = "password manager";
> +      desktopName = "Enpass";
> +      genericName = "Password manager";
> +      categories = "Application;Development;";

"Development" seems like an odd category for a password manager
