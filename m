From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 27 May 2019 17:42:30 +0000
Message-ID: <9415.c496273593@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-496273593
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edahlgren The idea with `nixGL` is to install a `nixGL` which correctly fits with your system. All the userspace driver will be provided by nix.

Unfortunately, for now, nixGL does not do any detection of the runtime setup and you need to setup it by yourself.
