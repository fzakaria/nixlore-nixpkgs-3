From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: GOG integration broken due to missing dependency
Date: Wed, 22 Jan 2020 04:26:48 +0000
Message-ID: <65416.c577001741@nixpkgs.nixlore.dev>
In-Reply-To: <65416@nixpkgs.nixlore.dev>
References: <65416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65416#issuecomment-577001741
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `glib-networking` to `buildInputs` in `pkgs/applications/misc/lutris/default.nix` doesn't seem to have any effect. GOG import still complains about the missing lib.
