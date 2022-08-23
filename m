From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New `nixos` executable
Date: Tue, 23 Aug 2022 20:28:39 +0000
Message-ID: <54188.c1224829031@nixpkgs.nixlore.dev>
In-Reply-To: <54188@nixpkgs.nixlore.dev>
References: <54188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54188#issuecomment-1224829031
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about `nixos gc -d` for `nix-collect-garbage -d && /nix/var/nix/profiles/system/bin/switch-to-configuration boot`?
