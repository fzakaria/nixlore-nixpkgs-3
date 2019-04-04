From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Thu, 04 Apr 2019 15:23:22 +0000
Message-ID: <58960.r222822666@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#pullrequestreview-222822666
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR!
You forgot to include the callPackage line in `pkgs/top-level/all-package.nix` declaring crumbs. I also left a few comments to improve the derivation, but they are not so important.
