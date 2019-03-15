From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add per-user services
Date: Fri, 15 Mar 2019 14:08:43 +0000
Message-ID: <26128.c473299799@nixpkgs.nixlore.dev>
In-Reply-To: <26128@nixpkgs.nixlore.dev>
References: <26128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26128#issuecomment-473299799
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These user services would still be configured in the root level configuration of `/etc/nixos/configuration.nix` right? So this is more for the root user to pre-configure user-level services rather than for the non-root user to declaratively configure their services independently of the root.
