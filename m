From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ns-usbloader
Date: Fri, 28 Jul 2023 19:28:23 +0000
Message-ID: <85652.c1656218993@nixpkgs.nixlore.dev>
In-Reply-To: <85652@nixpkgs.nixlore.dev>
References: <85652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85652#issuecomment-1656218993
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a concept up and running. It took a while, mainly due to the jar file it generates is not reproducible out of the box. It is in the PR. If you want something today while the PR gets worked out, you can run `nix run github:soupglasses/dotfiles?dir=home-manager#ns-usbloader`. However, i make no promises for keeping this around after the PR.
