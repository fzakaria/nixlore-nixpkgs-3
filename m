From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add per-user services
Date: Fri, 15 Mar 2019 16:35:50 +0000
Message-ID: <26128.c473356432@nixpkgs.nixlore.dev>
In-Reply-To: <26128@nixpkgs.nixlore.dev>
References: <26128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26128#issuecomment-473356432
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai You're right, this is indeed about pre-configuring a user-level service for a *single* user through `/etc/nixos/configuration.nix`, something like `systemd.user."alice".services`, as the current system only allows to configure a user service either for *every* user or for no one.

Declarative configuration for non-root users is the domain of projects like https://github.com/rycee/home-manager .
