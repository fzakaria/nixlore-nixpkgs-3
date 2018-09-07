From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Fri, 07 Sep 2018 23:06:33 +0000
Message-ID: <46062.rc216107061@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216107061
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    sha256 = "18dvzh2bfmq320s2qi6cqn0qc32y9yl2wdwj518aq8bds78yqqx2";
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Patchwork";
> +    exec = "patchwork";
> +    icon = "$out/share/patchwork/";
> +    comment = "Decentralized messanging and sharing app";

Typo:

> Decentralized **messaging** and sharing app
