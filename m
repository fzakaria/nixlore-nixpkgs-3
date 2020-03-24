From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 80.0.3987.132 -> 80.0.3987.149
Date: Tue, 24 Mar 2020 15:01:28 +0000
Message-ID: <82874.c603290476@nixpkgs.nixlore.dev>
In-Reply-To: <82874@nixpkgs.nixlore.dev>
References: <82874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82874#issuecomment-603290476
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos Sure, I can run/test chromium on this system as well.

Awesome, in that case I would like to cc you (@danielfullmer) for the `nixos-unstable` builds and @Frostman for the `nixos-stable` builds to split the work and optimize the testing if that's ok for both of you :)

> `chromiumDev` failed to build [...]

@thefloweringash thanks for notifying me :) I've reverted https://github.com/NixOS/nixpkgs/commit/02ca096a85eced0d653004ae95f7cc6d8597b13e and after https://github.com/NixOS/nixpkgs/pull/83290 is merged (which'll probably take a few weeks to hit the channel, but I feel a bit more comfortable pushing this to staging first) it should be fine again (my build is still running but at least it get's past the configuration phase now).
