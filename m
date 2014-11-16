From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pidgin-with-plugins derivation
Date: Sun, 16 Nov 2014 23:27:36 +0000
Message-ID: <5009.c63245109@nixpkgs.nixlore.dev>
In-Reply-To: <5009@nixpkgs.nixlore.dev>
References: <5009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5009#issuecomment-63245109
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed travis's error isn't because of you. But use chroot build locally to be sure that it builds 100%.
`nix.useChroot = true;` in your `configuration.nix`
