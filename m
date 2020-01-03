From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: cleanup services
Date: Fri, 03 Jan 2020 15:26:58 +0000
Message-ID: <76885.rc362848962@nixpkgs.nixlore.dev>
In-Reply-To: <76885.patch.9458ec4115f0@nixpkgs.nixlore.dev>
References: <76885@nixpkgs.nixlore.dev> <76885.patch.9458ec4115f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76885#discussion_r362848962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -777,11 +777,8 @@ in
> [...]
> -        cups = {};
> -        ftp = {};
>          i3lock = {};
>          i3lock-color = {};
> -        screen = {};
>          vlock = {};
>          xlock = {};
>          xscreensaver = {};

The remaining ones would need custom modules -> That's why I leave them out for this pr.
