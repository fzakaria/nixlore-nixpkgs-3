From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SmartOS support?
Date: Sun, 28 May 2023 03:37:11 +0000
Message-ID: <79101.c1565842849@nixpkgs.nixlore.dev>
In-Reply-To: <79101@nixpkgs.nixlore.dev>
References: <79101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79101#issuecomment-1565842849
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue? I'm not sure if it's in the right repo.

If the scope is just building/installing the Nix package manager itself, the ideal venue is https://github.com/nixos/nix

If you are indeed asking about support _in nixpkgs_, https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md outlines where existing platforms stand and roughly what it takes to raise the support level.
