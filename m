From: "nicholasknight" <nicholasknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Thu, 28 Apr 2016 00:16:27 +0000
Message-ID: <12072.c215270671@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-215270671
X-GitHub-Login: nicholasknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started playing with Nix and quickly ran into this on OS X. :(

Is this heavily dependent on internal development work in Nix, or is there something I, as someone not familiar with the internals, can do to move it forward?

If the answer is "take over MariaDB maintenance in nixpkgs because the current maintainer(s) lack time", that's something I'm willing to try. I just really don't want to maintain a separate fork and make all our engineers use it for an indeterminate period of time.
