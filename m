From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corruption of files used during init(rd) prevents boot
Date: Wed, 29 May 2024 07:28:22 +0000
Message-ID: <61755.c2136722182@nixpkgs.nixlore.dev>
In-Reply-To: <61755@nixpkgs.nixlore.dev>
References: <61755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61755#issuecomment-2136722182
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech were you able to identify or diagnose what caused the failure?

And given this report mentions several aspects, when you say you ran into this issue, do you mean:
- the null-bytes on `/var/lib/nixos` files
- the issue reported in #26788
- the failure to boot
- the btrfs partition running out of space
- any combination of the above or related issues
