From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 29 Aug 2019 16:52:46 +0000
Message-ID: <66600.r281588869@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#pullrequestreview-281588869
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also noticed `NIX_LDFLAGS = "-lgcc_s"; # for pthread_cancel` from the history of our [squashfsTools](https://github.com/NixOS/nixpkgs/blob/56fa7ec87f5ba8658bea3635e2fb22785832cb29/pkgs/tools/filesystems/squashfs/default.nix). Is that needed?

And how about CVEs listed against `squashfsTools` at version 4.3? Any?
