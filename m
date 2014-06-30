From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Mon, 30 Jun 2014 15:15:10 +0000
Message-ID: <3143.c47544175@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-47544175
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from commenting more the code, how should I proceed to factorize bootFileSystems and closestMountPoint functions between grub.nix and stage-1.nix?
