From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Wed, 07 Nov 2018 10:41:45 +0000
Message-ID: <48881.c436581713@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-436581713
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto if nextcloud is enabled, the nextcloud module creates a `services.nginx.virtualHosts` with name `${cfg.hostName}` pointing to the nextcloud installation.
