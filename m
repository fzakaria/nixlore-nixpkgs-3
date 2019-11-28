From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 12.4.3 -> 12.5.0
Date: Thu, 28 Nov 2019 08:25:16 +0000
Message-ID: <74278.r324117312@nixpkgs.nixlore.dev>
In-Reply-To: <74278@nixpkgs.nixlore.dev>
References: <74278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74278#pullrequestreview-324117312
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't think this is right... `moretea.yarn2nix` was recently renamed to `yarn2nix`; maybe your nix-shell was using an old version of nixpkgs?
