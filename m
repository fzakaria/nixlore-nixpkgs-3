From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: Just refer to `self`, not `super`, or `res`
Date: Sun, 03 Feb 2019 06:27:25 +0000
Message-ID: <55097.c460027017@nixpkgs.nixlore.dev>
In-Reply-To: <55097@nixpkgs.nixlore.dev>
References: <55097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55097#issuecomment-460027017
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the grand idea was to make pg default.nix an overlay. For example, packages are also "overlay" https://github.com/nixos/nixpkgs/blob/755e824291623e9610fb1a5b8656dab5901e236c/pkgs/servers/sql/postgresql/packages.nix

Not sure that was a great idea...
