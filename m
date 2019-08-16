From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Fri, 16 Aug 2019 08:08:50 +0000
Message-ID: <30336.c521925797@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-521925797
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just packaged Tusk.AppImage, and it was trivial (https://github.com/NixOS/nixpkgs/pull/66710). It seems like we could implement buildAppImagePackage now? Only need url and sha to fill in the derivation template from pull request that is also used by ~5 other AppImage packages. Seems needless to create a new nix pkg for each.
