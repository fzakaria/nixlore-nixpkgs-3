From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Add gnutar and gzip to gitlab-sidekiq's path
Date: Tue, 17 Sep 2019 07:29:04 +0000
Message-ID: <68908.rc325017867@nixpkgs.nixlore.dev>
In-Reply-To: <68908.rc324728345@nixpkgs.nixlore.dev>
References: <68908@nixpkgs.nixlore.dev> <68908.rc324728345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68908#discussion_r325017867
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -673,6 +673,8 @@ in {
>          openssh
>          nodejs
>          gnupg
> +        gnutar

Does this look okay?
