From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sun, 31 Mar 2019 02:51:55 +0000
Message-ID: <58588.rc270648125@nixpkgs.nixlore.dev>
In-Reply-To: <58588.rc270636385@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev> <58588.rc270636385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#discussion_r270648125
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5391,4 +5391,9 @@
>      github = "minijackson";
>      name = "Rémi Nicole";
>    };
> +  shazow = {

I think the ordering of the maintainer list is not related to this PR, so I recommend not worrying about it. I'm worried the reordering will cause a bunch of merge conflicts in new PRs too.
