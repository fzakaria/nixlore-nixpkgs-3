From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aggregateModules: fix x-compilation for out-of-tree kernel modules
Date: Mon, 29 Jul 2019 05:32:25 +0000
Message-ID: <65535.c515850472@nixpkgs.nixlore.dev>
In-Reply-To: <65535@nixpkgs.nixlore.dev>
References: <65535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65535#issuecomment-515850472
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tested this by cross-compiling NixOS Ext4 install image to `aarch64-linux`, but this is certainly not a minimal repro.
