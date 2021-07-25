From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 25 Jul 2021 18:56:51 +0000
Message-ID: <53901.c886243339@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-886243339
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lose the option of running their systems with secure boot disabled.

> not without reconfiguring your BIOS at every reboot

This sounds like FUD to me. I don't see why Windows11 making it a requirement makes the hardware or firmware behave differently than it has for years. I'd be interested in primary sources if you can provide some.

I have a different approach to this PR in progress, but I don't think this particular implementation is good or worth merging: the lifecycle around signing is unfit for purpose. To that end, I'm closing this because I would be -1 on an implementation similar to this merging.
