From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 01 Apr 2025 14:25:37 +0000
Message-ID: <50209.c2769564266@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2769564266
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you mean something like `services.zulip.enable = true`? If it is doable, then definitely yes. But does this mean converting a flake.nix setup to a .nix file that is usually in the Nixpkgs? I don't know the nuances between the setups, and so can't definitively answer. Perhaps it would be similar to [Matrix](https://nixos.wiki/wiki/Matrix)?
