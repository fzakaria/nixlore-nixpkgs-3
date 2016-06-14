From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Tue, 14 Jun 2016 16:30:57 +0000
Message-ID: <16017.c225938510@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-225938510
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on getting rid of `go-packages.nix`, but :-1: on the JSON stuff. `goDeps` could easily be expressed as a attribute set, obviating the need for features such as `include`, which are already available in the Nix language. (Actually it occurs to me that `pkgs/development/go-modules/libs.json` is really `go-packages.nix` in disguise.)
