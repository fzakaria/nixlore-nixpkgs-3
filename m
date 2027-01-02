From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools, gnat-bootstrap: revert patchelf overrides
Date: Sat, 02 Jan 2027 07:21:50 +0000
Message-ID: <610461.c8301675391@nixpkgs.nixlore.dev>
In-Reply-To: <610461@nixpkgs.nixlore.dev>
References: <610461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610461#issuecomment-8301675391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested atop the current staging-next:
 - `nix build -f. gnat`
 - `nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-unknown-linux-gnu`

The rebuild amount isn't very high, but I see no need to hurry here.
