From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hwdb fails to build during nixos-rebuild on 17.09 channel
Date: Sun, 25 Feb 2018 06:11:00 +0000
Message-ID: <35020.c368286447@nixpkgs.nixlore.dev>
In-Reply-To: <35020@nixpkgs.nixlore.dev>
References: <35020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35020#issuecomment-368286447
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `nix-store --verify --repair`  or `nix-store --repair-path` though I would expect to fix such issues.
