From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: Isolate the service
Date: Fri, 16 Aug 2019 04:46:00 +0000
Message-ID: <62936.c521882186@nixpkgs.nixlore.dev>
In-Reply-To: <62936@nixpkgs.nixlore.dev>
References: <62936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62936#issuecomment-521882186
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled PrivateUsers and the service worked. Checked with test nixos/tests/memcached.nix. Added to config memcached.nix <nixpkgs/nixos/modules/profiles/hardened.nix>
