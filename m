From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] device-tree_rpi: fix platforms
Date: Thu, 30 Apr 2020 11:23:46 +0000
Message-ID: <84738.c621773105@nixpkgs.nixlore.dev>
In-Reply-To: <84738@nixpkgs.nixlore.dev>
References: <84738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84738#issuecomment-621773105
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. This package will probably be obsoleted by queued changes to the device-tree code, so might be gone in the next release cycle. Is there a proper way to deprecate a package, or are they generally just removed?

We have `pkgs/top-level/aliases.nix` for package deprecations.
