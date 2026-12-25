From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnircm: init at 1.1.1
Date: Fri, 25 Dec 2026 03:17:17 +0000
Message-ID: <607113.rc5052172754@nixpkgs.nixlore.dev>
In-Reply-To: <607113.patch.c490652da96e@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev> <607113.patch.c490652da96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#discussion_r5052172754
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225031717.bWnucpZYUew6YBHx6Nh_PNQAV_ihW0lQuJRhGI7lAwE@z>

> diff --git a/pkgs/by-name/om/omnircm/package.nix b/pkgs/by-name/om/omnircm/package.nix

This should probably be in the `postInstall` phase
