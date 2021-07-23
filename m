From: "rpgwaiter" <rpgwaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Fri, 23 Jul 2021 04:43:31 +0000
Message-ID: <80037.c885395326@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#issuecomment-885395326
X-GitHub-Login: rpgwaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can vouch for the composer support. I've shoehorned it into a flake-managed Laravel project and built a working package and module with it. It's the only solution I've found to do this successfully. To see it in action: `nix build --no-write-lock-file "git+https://git.based.zone/rpgwaiter/basedfilehost?ref=main"`

Composer build support is sorely missing in the nix ecosystem, I was surprised to find this old PR working fantastically. I can't vouch for the Snipe-it package or module specifically, but the composer support gets my seal of approval for what that's worth.
