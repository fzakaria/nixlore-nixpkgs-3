From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Wed, 11 Dec 2019 08:17:04 +0000
Message-ID: <74174.c564429253@nixpkgs.nixlore.dev>
In-Reply-To: <74174@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#issuecomment-564429253
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also tested that when applying this change together with #75484, `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux -I nixpkgs=~/nixpkgs-r13y --check` now succeeds
