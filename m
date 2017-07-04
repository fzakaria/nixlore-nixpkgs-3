From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Tue, 04 Jul 2017 07:02:02 +0000
Message-ID: <27065.c312797100@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-312797100
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB The very fact that the feature in question is obviously not about NixOS but about NixPkgs makes your objection look more harsh than precise.

Realistically, before trying to implement such a feature, it _is_ an obviously good idea to discuss it, because if you miss any assumptions or development plans, the feature becomes too hard to keep rebased.

Also, NixPkgs has a better track record on rejecting useful-but-maintenance-costly features than on accepting big useful changes anyway… Especially if Nix itself has to be patched…
