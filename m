From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Tue, 17 Dec 2019 21:54:09 +0000
Message-ID: <75832.c566766081@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#issuecomment-566766081
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you add an entry in [`pkgs/development/node-packages/default-v13.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default-v13.nix) (see [`pkgs/development/node-packages/default-v10.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default-v10.nix) for examples) that overrides the package to insert the dependencies.
