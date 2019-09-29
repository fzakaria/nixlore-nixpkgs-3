From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling both module cmt.nix and plasma5.nix throws a failed assertion and build aborts
Date: Sun, 29 Sep 2019 18:32:36 +0000
Message-ID: <69282.c536328589@nixpkgs.nixlore.dev>
In-Reply-To: <69282@nixpkgs.nixlore.dev>
References: <69282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69282#issuecomment-536328589
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e49049493a8c9fb6e200684c68f09a4aa1732cba/nixos/modules/services/x11/desktop-managers/plasma5.nix#L214

Found the culprit. Can we disable by default so that users can choose? The default generated configuration.nix has the option by default so I don't see the reason why it needs to also be defaulted in plasma5.nix
