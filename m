From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Thu, 14 Nov 2019 21:23:27 +0000
Message-ID: <60339.c554086093@nixpkgs.nixlore.dev>
In-Reply-To: <60339@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#issuecomment-554086093
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you update `nixos/tests/wireguard/default.nix` to let `peer1` use `publicKeyFile`, so we have test coverage?

`peer1` now uses `publicKeyFile` and the tests pass. I've also rebased on the latest `master`.
