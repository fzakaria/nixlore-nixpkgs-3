From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: show better progress during nix builds
Date: Tue, 09 Jun 2015 20:53:07 +0000
Message-ID: <8252.c110501052@nixpkgs.nixlore.dev>
In-Reply-To: <8252@nixpkgs.nixlore.dev>
References: <8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8252#issuecomment-110501052
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like most of the progress we care about would be coming from `nix-build` and/or `nix-env`. `nixos-rebuild` would get it for free if those could provide it.
