From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sun, 18 Jun 2017 00:47:26 +0000
Message-ID: <9415.c309249312@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-309249312
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone had any luck with proprietary nvidia driver?

@olejorgenb I use `LD_LIBRARY_PATH=/usr/lib/nvidia-375 myprogram` to get OpenGL programs inside `nix-shell` on Ubuntu to work on NVIDIA.
