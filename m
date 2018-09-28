From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/accountservice: Don't restart account-daemon on upgrades
Date: Fri, 28 Sep 2018 12:03:46 +0000
Message-ID: <45936.c425414111@nixpkgs.nixlore.dev>
In-Reply-To: <45936@nixpkgs.nixlore.dev>
References: <45936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45936#issuecomment-425414111
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having "systemd.services.accounts-daemon.restartIfChanged = false" in configuration.nix solves the issue for me, so this seems valid...
