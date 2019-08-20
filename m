From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename iso_graphical to iso_plasma5
Date: Tue, 20 Aug 2019 02:45:13 +0000
Message-ID: <66640.c522829845@nixpkgs.nixlore.dev>
In-Reply-To: <66640@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640#issuecomment-522829845
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A random though that occurred: using a graphical iso (or session) should pre-seed the configuration.nix with the configuration for that DE. This would add value to having the additional DE, as this allows the end-user to test the DE, and have a reasonable assumption that once it is installed it will run as it did with the installer media. Though, this does imply more work to get there.
