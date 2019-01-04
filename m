From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{2,3}Packages.pytest-repeat: fix build
Date: Fri, 04 Jan 2019 00:41:26 +0000
Message-ID: <53360.c451323618@nixpkgs.nixlore.dev>
In-Reply-To: <53360@nixpkgs.nixlore.dev>
References: <53360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53360#issuecomment-451323618
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` at it again normalizing those patches and resulting in a different hash than tooling provides.
Correct hash in the [output](https://logs.nix.ci/?key=nixos/nixpkgs.53360&attempt_id=8fcdd2bf-2926-4265-9af1-8d0c178b8643).
