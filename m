From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Tue, 22 Jan 2019 12:16:03 +0000
Message-ID: <50763.c456378899@nixpkgs.nixlore.dev>
In-Reply-To: <50763@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#issuecomment-456378899
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why this is necessary. The Nix expression will be checked eventually anyway by nixos-rebuild...
