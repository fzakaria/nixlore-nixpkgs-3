From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some of the default fonts are nonfree, and not marked as such
Date: Sun, 07 Aug 2016 06:02:15 +0000
Message-ID: <17571.c238065597@nixpkgs.nixlore.dev>
In-Reply-To: <17571@nixpkgs.nixlore.dev>
References: <17571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17571#issuecomment-238065597
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/servers/x11/xorg/default.nix` file is generated automatically, so the license meta-attribute would need to be added to `pkgs/servers/x11/xorg/overrides.nix`.
