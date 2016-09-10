From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildGoPackage: deps.json -> deps.nix in NIXON
Date: Sat, 10 Sep 2016 20:49:28 +0000
Message-ID: <18487.c246139431@nixpkgs.nixlore.dev>
In-Reply-To: <18487@nixpkgs.nixlore.dev>
References: <18487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18487#issuecomment-246139431
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages build fine but it seems like you forgot to update the docs. May I also suggest that we take this opportunity to mention the removal of `goPackages` in `nixos/doc/manual/release-notes/rl-1609.xml`.
