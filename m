From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 19:27:29 +0000
Message-ID: <86943.c624843637@nixpkgs.nixlore.dev>
In-Reply-To: <86943@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#issuecomment-624843637
X-GitHub-Login: ObserverOfTime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about patching it so that it prefixes `/opt` with `${pkgs.discord}` or the corresponding flavor selected by the `--flavor` flag on runtime instead? This should probably be handled upstream by adding a `--nix` flag (akin to bb010g/betterdiscordctl#59) and enabling it by default in the nix package.
