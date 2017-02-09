From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Thu, 09 Feb 2017 23:22:33 +0000
Message-ID: <22600.c278807957@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278807957
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea it looks like that's the case.  I would love to simplify into a single nix package based on the deb with a option to disable the fuse mount.  Or if the fuse mount is just initialized by the desktop client then we can install everything and people can opt in based on how they use keybase.  I personally only use the CLI client.
