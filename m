From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add pitivi, gstreamer powered non-linear video editor
Date: Sat, 22 Mar 2014 14:56:04 +0000
Message-ID: <2001.c38353581@nixpkgs.nixlore.dev>
In-Reply-To: <2001@nixpkgs.nixlore.dev>
References: <2001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2001#issuecomment-38353581
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `gdk_pixbuf` to buildInputs and set `$XDG_ICON_DIRS` to `$XDG_DATA_DIRS` to get the icons. See `pkgs/applications/graphics/shotwell/default.nix` for an example
