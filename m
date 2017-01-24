From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Tue, 24 Jan 2017 01:01:58 +0000
Message-ID: <22054.rc97454108@nixpkgs.nixlore.dev>
In-Reply-To: <22054.patch.d6abf9a9beba@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.patch.d6abf9a9beba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r97454108
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -284,6 +284,7 @@
>        glance = 266;
>        couchpotato = 267;
>        gogs = 268;
> +      trezord = 269;

What sort of data does trezord own?
