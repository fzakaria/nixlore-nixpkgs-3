From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 packages missing from binary cache
Date: Tue, 15 Nov 2016 21:18:31 +0000
Message-ID: <20445.c260771435@nixpkgs.nixlore.dev>
In-Reply-To: <20445@nixpkgs.nixlore.dev>
References: <20445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20445#issuecomment-260771435
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What actually determines the release-channel packages that get built into the cache? For the trunk-combined job, `nixos/release-combined.nix` calls `pkgs/top-level/release.nix`, but I don't see that anywhere in `nixos/release.nix`.
