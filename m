From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Sat, 13 Oct 2018 16:13:08 +0000
Message-ID: <48311.c429554030@nixpkgs.nixlore.dev>
In-Reply-To: <48311@nixpkgs.nixlore.dev>
References: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311#issuecomment-429554030
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, just merged bae3fd3d83cc9f227ae7974c32506afdda103ea6 which fixes vulkan-loader. @xeji, do you think I can re-revert https://github.com/NixOS/nixpkgs/commit/ac6f4851480e3a7016a2257a62c34ed46dcea789?
