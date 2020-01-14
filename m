From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NOT READY: imagefree: (embedded libpng): apng support
Date: Tue, 14 Jan 2020 03:06:18 +0000
Message-ID: <77655.c573977868@nixpkgs.nixlore.dev>
In-Reply-To: <77655@nixpkgs.nixlore.dev>
References: <77655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77655#issuecomment-573977868
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to patch `freeimage` to use our `libpng`. It already supports apng:
https://github.com/NixOS/nixpkgs/blob/41d333e024c692f329e50b5f853f02535e4dfb82/pkgs/development/libraries/libpng/default.nix#L6-L10
There is already patch for this in ArchLinux: https://git.archlinux.org/svntogit/community.git/tree/trunk?h=packages/freeimage
