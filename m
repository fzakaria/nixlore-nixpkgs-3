From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly fix nixos-version --hash when building from Git
Date: Tue, 09 Aug 2016 14:32:32 +0000
Message-ID: <17610.c238571992@nixpkgs.nixlore.dev>
In-Reply-To: <17610@nixpkgs.nixlore.dev>
References: <17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17610#issuecomment-238571992
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I'm using `.git-revision` is that it also works with the nixpkgs channels, see `nixos/lib/make-channel.nix`, which don't contain the `.git` directory. What is your problem with the `.git-revision` file in the root directory? We already have had `.version-suffix` following the same principle.
