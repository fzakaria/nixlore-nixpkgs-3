From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sat, 30 Mar 2019 23:25:04 +0000
Message-ID: <58588.rc270644927@nixpkgs.nixlore.dev>
In-Reply-To: <58588.rc270636385@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev> <58588.rc270636385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#discussion_r270644927
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5391,4 +5391,9 @@
>      github = "minijackson";
>      name = "Rémi Nicole";
>    };
> +  shazow = {

I'd just order it in a commit before the one adding yourself.
