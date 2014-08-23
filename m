From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added git-run to node packages
Date: Sat, 23 Aug 2014 08:17:58 +0000
Message-ID: <3108.c53146495@nixpkgs.nixlore.dev>
In-Reply-To: <3108@nixpkgs.nixlore.dev>
References: <3108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3108#issuecomment-53146495
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to add git-run and regenerate with npm2nix, but it looks like npm2nix _now_ treats git specifiers as branches, not tags, so I failed.

@rbvermaa , should npm2nix be able to generate node-packages-generated.nix now?
