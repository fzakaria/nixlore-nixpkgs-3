From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.2 -> 4.8.3
Date: Tue, 06 Mar 2018 21:27:19 +0000
Message-ID: <36388.c370934308@nixpkgs.nixlore.dev>
In-Reply-To: <36388@nixpkgs.nixlore.dev>
References: <36388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36388#issuecomment-370934308
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. Looks like `nix-prefetch-git` (which I used here) stored the qemu-xen git checkout under a different hash on my machine, so the build worked on my machine with that hash. I suspect this is related to the many git submodules included in qemu-xen.
