From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile binary utility in xf86videointel
Date: Tue, 16 Dec 2014 10:08:33 +0000
Message-ID: <5352.c67137155@nixpkgs.nixlore.dev>
In-Reply-To: <5352@nixpkgs.nixlore.dev>
References: <5352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5352#issuecomment-67137155
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/servers/x11/xorg/default.nix` is a generated file so it shouldn't be modified directly. Extra dependencies can be added to `pkgs/servers/x11/xorg/overrides.nix` instead.
