From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Adding a /opt symlink for easier installation of non-free, closed-source packages
Date: Sun, 07 Oct 2018 15:30:28 +0000
Message-ID: <47997.c427662023@nixpkgs.nixlore.dev>
In-Reply-To: <47997@nixpkgs.nixlore.dev>
References: <47997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47997#issuecomment-427662023
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For problematic software you can use libredirect. There are several examples in nixpkgs, one at random:
https://github.com/NixOS/nixpkgs/blob/938a0ddf4a05137907ac019a793c26a29b13a1b9/nixos/modules/services/networking/pptpd.nix#L88-L90
