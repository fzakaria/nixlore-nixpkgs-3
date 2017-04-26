From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:47:34 +0000
Message-ID: <25246.c297454306@nixpkgs.nixlore.dev>
In-Reply-To: <25246@nixpkgs.nixlore.dev>
References: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246#issuecomment-297454306
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but it takes a while and you need to know what to look for. The EC2 console mechanism is pretty shitty. Something about `xen_blkfront` being missing I think.

I'll poke around at `requiredKernelConfig`, thanks. I assume the asserts got lost somewhere along the way.
