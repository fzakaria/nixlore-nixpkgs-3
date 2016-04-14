From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 14:15:27 +0000
Message-ID: <14683.c209964124@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209964124
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep getting

> error: attribute ‘environment.systemPackages’ at nixos/modules/services/networking/syncthing.nix:132:5 already defined at nixos/modules/services/networking/syncthing.nix:121:9

but I'm not seeing why ... perhaps an issue on my end. Reverting this patch fixes it, tho
