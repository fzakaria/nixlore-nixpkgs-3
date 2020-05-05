From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 17:56:09 +0000
Message-ID: <66856.rc420299766@nixpkgs.nixlore.dev>
In-Reply-To: <66856.patch.29941db6bd33@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.patch.29941db6bd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420299766
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -540,6 +540,8 @@ mapAliases ({
>    surf-webkit2 = surf; # added 2017-04-02
>    sup = throw "deprecated in 2019-09-10: abandoned by upstream";
>    system_config_printer = system-config-printer;  # added 2016-01-03
> +  systemd-cryptsetup-generator = throw "included into a generic systemd already"; # added 2020-04-30

Shouldn't this be `already included in a generic systemd build`?
