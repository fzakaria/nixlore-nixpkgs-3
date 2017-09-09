From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge, modules/matterbridge: init at 1.1.0
Date: Sat, 09 Sep 2017 13:53:28 +0000
Message-ID: <28892.rc137926992@nixpkgs.nixlore.dev>
In-Reply-To: <28892@nixpkgs.nixlore.dev>
References: <28892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28892#discussion_r137926992
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      matterbridge = 281;

Why is a dynamic uid insufficient?
