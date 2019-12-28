From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Sat, 28 Dec 2019 11:46:20 +0000
Message-ID: <3542.c569409662@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-569409662
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about a  `nixos-rebuild remove-old-entries` command ?  

I find the current UX a bit clunky; as you need to remember to run `nix-collect-garbage`  as root (to get the `system` profile) and then also run `nixos-rebuild` afterwards which I forget often.
