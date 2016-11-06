From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.download-curl needs to use a new revision
Date: Sun, 06 Nov 2016 17:31:20 +0000
Message-ID: <20141.c258696190@nixpkgs.nixlore.dev>
In-Reply-To: <20141@nixpkgs.nixlore.dev>
References: <20141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20141#issuecomment-258696190
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is available in `master` already. For `release-16.09`, a PR that modifies `hackage-packages.nix` is probably a good-enough solution. These manual changes will be overwritten when `release-16.09` is updated the next time, but that won't hurt anyone.
