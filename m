From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer: ata5 error "READ DMA EXT" failed on healthy disk
Date: Sun, 28 Dec 2014 12:40:53 +0000
Message-ID: <5474.c68206090@nixpkgs.nixlore.dev>
In-Reply-To: <5474@nixpkgs.nixlore.dev>
References: <5474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5474#issuecomment-68206090
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched SATA-connectors on the disks to see whether anything changed, but that didn't make a difference. 

The drive is 4 years old, maybe it is about to fail but the older toolchain in Debian does not detect these early signs?
