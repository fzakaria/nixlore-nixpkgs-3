From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix target-host using fish
Date: Fri, 11 Oct 2019 11:33:23 +0000
Message-ID: <70734.c541027201@nixpkgs.nixlore.dev>
In-Reply-To: <70734@nixpkgs.nixlore.dev>
References: <70734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70734#issuecomment-541027201
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, why are we even messing with `PATH`? It seems less error-prone to call `$remoteNix` directly.
