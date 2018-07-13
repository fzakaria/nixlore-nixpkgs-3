From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rework stage.nix's extraPkgs
Date: Fri, 13 Jul 2018 13:55:20 +0000
Message-ID: <43079.c404840619@nixpkgs.nixlore.dev>
In-Reply-To: <43079@nixpkgs.nixlore.dev>
References: <43079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43079#issuecomment-404840619
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance you could:

1. add back the forceSystem function
2. add a builtins.trace log which says it is deprecated, and how to upgrade
3. a changelog entry with the same contents?

This broke a bunch of my stuff, and the only way to figure out how and why was to `git log -S forceSystem`.
