From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make the /nix/store writable under netboot images
Date: Sun, 02 Feb 2020 03:06:02 +0000
Message-ID: <20795.c581092979@nixpkgs.nixlore.dev>
In-Reply-To: <20795@nixpkgs.nixlore.dev>
References: <20795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20795#issuecomment-581092979
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 Seems like some necrobumping commenting here…
Is there any particualar reason you chose a fuse filesystem for overlaying? Seems like a slow solution compared to e.g. overlayfs
