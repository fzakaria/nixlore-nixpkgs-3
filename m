From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change kernel config: improve squashfs support of kernel
Date: Fri, 27 Feb 2015 13:38:48 +0000
Message-ID: <6476.c76395315@nixpkgs.nixlore.dev>
In-Reply-To: <6476@nixpkgs.nixlore.dev>
References: <6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6476#issuecomment-76395315
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure about `SQUASHFS_4K_DEVBLK_SIZE`. The description suggests it's mostly good for sequential workloads, which is probably not the case for the live CD use case.

The others seem fine.
