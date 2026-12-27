From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia: image suddenly glitched
Date: Sun, 27 Dec 2026 20:41:34 +0000
Message-ID: <607952.c8129995052@nixpkgs.nixlore.dev>
In-Reply-To: <607952@nixpkgs.nixlore.dev>
References: <607952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607952#issuecomment-8129995052
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is in-scope; all the nixos parts seem to work properly and the issue itself is an inherent edge-case in the driver itself.

Since the logs references GM107 (Maxwell) you're presumably also using the `legacy_580` driver which only receives compatibility and security patches from nvidia.
