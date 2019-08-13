From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/raspberryPi: use buildPackages for conf builders
Date: Tue, 13 Aug 2019 17:53:23 +0000
Message-ID: <66535.c520938854@nixpkgs.nixlore.dev>
In-Reply-To: <66535@nixpkgs.nixlore.dev>
References: <66535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66535#issuecomment-520938854
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I somehow ventured into `nixos/modules/system/boot/loader/raspberrypi` after trying to debug why the image wouldn't boot correctly (it was due to the latest `raspberrypifw` upstream) so I'll just close this since the `sd-image-aarch64.nix` works fine now.
