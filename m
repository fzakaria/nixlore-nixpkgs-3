From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building packages for custom NIX_STORE_DIR fails
Date: Mon, 23 Oct 2017 16:47:53 +0000
Message-ID: <25462.c338722554@nixpkgs.nixlore.dev>
In-Reply-To: <25462@nixpkgs.nixlore.dev>
References: <25462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25462#issuecomment-338722554
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was an issue with building nix inside a docker container. However, it builds fine in lxc container or chroot.
