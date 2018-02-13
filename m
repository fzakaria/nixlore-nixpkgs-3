From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add a postInstall hook
Date: Tue, 13 Feb 2018 15:00:10 +0000
Message-ID: <34906.c365292161@nixpkgs.nixlore.dev>
In-Reply-To: <34906@nixpkgs.nixlore.dev>
References: <34906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34906#issuecomment-365292161
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie are there many packages in nixpkgs which use `buildRustCrate` yet?

if so, do they all build? `nix-shell -p nox --run "nox-review wip"` <- just try this. if that works, i think we can merge.
