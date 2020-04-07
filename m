From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 07 Apr 2020 14:10:57 +0000
Message-ID: <82920.rc404839596@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r404839596
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -633,6 +633,7 @@
>    ./services/networking/iperf3.nix
>    ./services/networking/ircd-hybrid/default.nix
>    ./services/networking/iwd.nix
> +  ./services/networking/jitsi-meet.nix

I was wondering if perhaps services/web-apps might be a better place? I mean I know it's also more than just a web-app, e.g. prosody is in services/networking...
