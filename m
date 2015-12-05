From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Sat, 05 Dec 2015 14:57:17 +0000
Message-ID: <11367.c162205556@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-162205556
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this override fixed it for me: https://github.com/ttuegel/nixos-config/blob/fc382dcd19e7f2ed2e34157de2c85671138b6665/overrides/mesa_drivers.nix
