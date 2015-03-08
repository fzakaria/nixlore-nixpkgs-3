From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change kernel config: improve squashfs support of kernel
Date: Sun, 08 Mar 2015 13:02:26 +0000
Message-ID: <6476.c77747659@nixpkgs.nixlore.dev>
In-Reply-To: <6476@nixpkgs.nixlore.dev>
References: <6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6476#issuecomment-77747659
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, I've updated the squashfs related changes to the kernel config, removing the previously suggested SQUASHFS_4K_DEVBLK_SIZE and leaving only non-controversial changes. Many thanks for merging the PR :)
