From: "xcube16" <xcube16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Wed, 25 Nov 2020 02:09:08 +0000
Message-ID: <38635.c733416161@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-733416161
X-GitHub-Login: xcube16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this same issue with an 8GB laptop. When I run `nix-index` it stops at `+ querying available packages` and a nix-env process slowly eats up all the memory until the OOM killer gets it. I am able to install packages and do upgrades just fine, so I don't know why nix-index needs over 7GB.
