From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clamav does not work
Date: Sun, 14 May 2017 18:54:51 +0000
Message-ID: <25785.c301332175@nixpkgs.nixlore.dev>
In-Reply-To: <25785@nixpkgs.nixlore.dev>
References: <25785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25785#issuecomment-301332175
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add 
  services.clamav.daemon.enable = true;
  services.clamav.updater.enable = true;
to /etc/nixos/configuration.nix.
