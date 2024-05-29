From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't create /nix/var/nix/{gcroots,per-user}/per-user with 1777 permission
Date: Wed, 29 May 2024 14:18:32 +0000
Message-ID: <70874.c2137533925@nixpkgs.nixlore.dev>
In-Reply-To: <70874@nixpkgs.nixlore.dev>
References: <70874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70874#issuecomment-2137533925
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [ran into this](https://codeberg.org/binarycat/nix-inst/issues/1) while trying to use a tool that relies on those directories on a NixOS system created after 20.03. Are the directories supposed to be there or is there no guarantee?
