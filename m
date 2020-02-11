From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: 72.0.3 -> 73.0
Date: Tue, 11 Feb 2020 07:59:10 +0000
Message-ID: <79786.rc377483698@nixpkgs.nixlore.dev>
In-Reply-To: <79786.rc377425095@nixpkgs.nixlore.dev>
References: <79786@nixpkgs.nixlore.dev> <79786.rc377425095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79786#discussion_r377483698
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -88,6 +88,7 @@ in
>    fancontrol = handleTest ./fancontrol.nix {};
>    ferm = handleTest ./ferm.nix {};
>    firefox = handleTest ./firefox.nix {};
> +  firefox-esr = handleTest ./firefox.nix { esr = true; };

Good point, added that.
