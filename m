From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcb: enable XKB extension
Date: Sun, 14 Jul 2013 19:38:03 +0000
Message-ID: <754.c20942277@nixpkgs.nixlore.dev>
In-Reply-To: <754@nixpkgs.nixlore.dev>
References: <754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/754#issuecomment-20942277
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `pkgs/servers/x11/xorg/default.nix` is generated automatically. You should not edited it, because those changes will be lost the next time it's updated. Instead, a change like yours should be added to `overrides.nix`, which resides in the same directory.
