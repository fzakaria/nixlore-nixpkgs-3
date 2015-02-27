From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change kernel config: improve squashfs support of kernel
Date: Fri, 27 Feb 2015 15:23:49 +0000
Message-ID: <6476.c76411119@nixpkgs.nixlore.dev>
In-Reply-To: <6476@nixpkgs.nixlore.dev>
References: <6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6476#issuecomment-76411119
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My intended use case was to store squashfs images on a filesystem like, e.g., btrfs, and then use the images from VMs. Do you think the value for SQUASHFS_4K_DEVBLK_SIZE makes a difference for that? I thought/hoped a 4K block size would align better with the block size of the underlying filesystem? But here I'm really just guessing...
