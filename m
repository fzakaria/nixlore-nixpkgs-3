From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 14 May 2020 03:54:31 +0000
Message-ID: <84072.c628371040@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-628371040
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger Perhaps you have `boot.tmpOnTmpfs = true`? Since tmpfs by default is limited to half of physical RAM, you might try `systemd.services.nix-daemon.environment.TMPDIR = "/var/tmp";`.

I was building on Ubuntu 18.04 LTS, not NixOS. could cause some differences.
