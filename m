From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: enableParallelBuilding now effective
Date: Tue, 21 Nov 2017 08:15:44 +0000
Message-ID: <31887.c345949194@nixpkgs.nixlore.dev>
In-Reply-To: <31887@nixpkgs.nixlore.dev>
References: <31887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31887#issuecomment-345949194
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to perform `nixos-rebuild switch` after setting `nix.buildCores` in the configuration.nix: Nix tools read the value from `/etc/nix/nix.conf`.
