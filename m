From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: downgrade graphviz to 2.32
Date: Wed, 06 Mar 2019 13:41:43 +0000
Message-ID: <56957.c470111045@nixpkgs.nixlore.dev>
In-Reply-To: <56957@nixpkgs.nixlore.dev>
References: <56957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56957#issuecomment-470111045
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij is doing an effort atm to move package configurations from all-packages.nix into the package definitions itself (see e.g. https://github.com/NixOS/nixpkgs/pull/56088). Maybe it would be a better suited to put your change into `pkgs/tools/misc/plantuml/default.nix`?
