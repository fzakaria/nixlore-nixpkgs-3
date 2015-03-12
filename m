From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: support -j, --cores and --option. Closes #6755
Date: Thu, 12 Mar 2015 10:27:16 +0000
Message-ID: <6762.c78455381@nixpkgs.nixlore.dev>
In-Reply-To: <6762@nixpkgs.nixlore.dev>
References: <6762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6762#issuecomment-78455381
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I'm not sure nixos-rebuild should have the same docs as nixos-install. For example nixos-rebuild should also mention /etc/nix/nix.conf like nix-build does, whereas for nixos-install it would be only burden to read. I'd push this for now.
