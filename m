From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manpages fail to build
Date: Fri, 20 May 2016 15:49:37 +0000
Message-ID: <15580.c220643661@nixpkgs.nixlore.dev>
In-Reply-To: <15580@nixpkgs.nixlore.dev>
References: <15580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15580#issuecomment-220643661
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages I wanted to install were only available via the unstable channel (e.g. https://github.com/NixOS/nixpkgs/pull/15479 or https://github.com/NixOS/nixpkgs/pull/15468, also the latest version of factorio is not part of the latest stable release). But the unstable channel failed to build (same reason as above, the man pages failed to build), so I switched to the latest master to be sure it's not something which is already fixed in later versions.
