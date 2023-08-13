From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nix 2.0 commands in nixos-rebuild
Date: Sun, 13 Aug 2023 21:08:25 +0000
Message-ID: <45595.c1676462691@nixpkgs.nixlore.dev>
In-Reply-To: <45595@nixpkgs.nixlore.dev>
References: <45595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45595#issuecomment-1676462691
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, we could fix this today without actually relying on `nix-command`: set `--log-format bar-with-logs` on the existing nix commands. We would want to verify we are of a version that supports that, but that's not a big barrier to be honest.
