From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Manual: Container Networking with NM
Date: Thu, 10 Nov 2016 23:48:04 +0000
Message-ID: <20319.c259842034@nixpkgs.nixlore.dev>
In-Reply-To: <20319@nixpkgs.nixlore.dev>
References: <20319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20319#issuecomment-259842034
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Connman blacklist [containers and other special interfaces](https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/nixos/modules/services/networking/connman.nix#L49) by default.
It might be worth to do the same for other connection managers to be more user friendly and have better consistency.

> If there's a way to set a wildcard which sets all ve-\* interfaces to not be managed by Network Manager, that would be even better.

Network manager documentation mentions [support of wildcards](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html#device-spec) so that should be possible.
