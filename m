From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram Desktop doesn't work if installed from user space
Date: Sat, 18 May 2019 10:25:46 +0000
Message-ID: <25527.c493666205@nixpkgs.nixlore.dev>
In-Reply-To: <25527@nixpkgs.nixlore.dev>
References: <25527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25527#issuecomment-493666205
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems that the bug resurfaced.

On a perhaps two weeks old nixos-unstable, `nix-shell -p tdesktop` does not result in a usable Telegram desktop client (SIGABRT immediately on startup), while installing it using `/etc/nixos/configuration.nix` works nicely.
