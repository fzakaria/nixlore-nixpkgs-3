From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamgamp.lv2: init at unstable-2020-05-14
Date: Sat, 13 Jun 2020 19:27:43 +0000
Message-ID: <82835.rc439763034@nixpkgs.nixlore.dev>
In-Reply-To: <82835.patch.165201af8a80@nixpkgs.nixlore.dev>
References: <82835@nixpkgs.nixlore.dev> <82835.patch.165201af8a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82835#discussion_r439763034
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tamgamp.lv2/default.nix b/pkgs/applications/audio/tamgamp.lv2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +       - Peavey 5150II crunch channel
> +       - Peavey 5150II lead channel
> +       - VOX AC-30 Brilliant channel
> +       - VOX AC-30 normal channel
> +     '';
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

the source comes with an LGPL-3.0 license, i'm not sure if that should be `lgpl3` or `lgpl3Plus`
