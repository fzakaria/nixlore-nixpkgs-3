From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Tue, 14 Apr 2020 17:48:50 +0000
Message-ID: <85074.c613585812@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-613585812
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably test this with `nixos-rebuild build-vm -I nixpkgs=/path/to/this/pr/checked/out` and starting the VM afterwards.
