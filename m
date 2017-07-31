From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 21:26:00 +0000
Message-ID: <27796.rc130466347@nixpkgs.nixlore.dev>
In-Reply-To: <27796@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#discussion_r130466347
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      postage = 281;

Why static uid?
