From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Thu, 20 Jul 2017 20:33:04 +0000
Message-ID: <19703.c316821665@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-316821665
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has low priority for me, so I never seem to have time for it.

It basically works and I use this on my own system. But there was a request for running nextcloud directly from the nix store, unlike what's happening here -- running "rsync /nix/store/...-nextcloud /var/lib/nextcloud" on every start.

If anyone has time to work on this, please do.
