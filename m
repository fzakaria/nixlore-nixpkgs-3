From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishMinimal: rename to fish.minimal
Date: Sun, 20 Dec 2026 14:36:39 +0000
Message-ID: <510353.c7888575477@nixpkgs.nixlore.dev>
In-Reply-To: <510353@nixpkgs.nixlore.dev>
References: <510353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510353#issuecomment-7888575477
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the goal is to stop the bot from bumping fishMinimal, then I think we can try https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates#Disabling_nixpkgs-update_for_individual_packages

Otherwise this breaks caching of the fish minimal package unless you add an alias back, which defeats the purpose of removing it.
