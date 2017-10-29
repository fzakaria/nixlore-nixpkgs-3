From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: remove "getty@tty1.service" conflict definition
Date: Sun, 29 Oct 2017 10:49:10 +0000
Message-ID: <30893.rc147577433@nixpkgs.nixlore.dev>
In-Reply-To: <30893.patch.4a180dac60e0@nixpkgs.nixlore.dev>
References: <30893@nixpkgs.nixlore.dev> <30893.patch.4a180dac60e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30893#discussion_r147577433
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -125,7 +125,6 @@ in
>        "getty@tty1.service"
>      ];
>  
> -    systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];

@lheckemann @teh what was the motivation for this in the first place?
