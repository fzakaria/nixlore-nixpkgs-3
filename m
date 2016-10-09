From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 09 Oct 2016 07:09:16 +0000
Message-ID: <18868.rc82516477@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80380238@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80380238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r82516477
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    inherit (data) version;
> +    name = "enpass-${version}";
> +
> +    desktopItem = makeDesktopItem {
> +      name = "Enpass";
> +      exec = "$out/bin/Enpass";
> +      #icon = "Enpass";
> +      comment = "password manager";

removed
