From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 29 Sep 2021 14:44:19 +0000
Message-ID: <53901.c930245692@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-930245692
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used @frogamic approach on my laptop and I'd really like to see this in NixOS.
Is anyone working on a new PR at the moment?
If not, I'd be happy to work on the caveats mentioned by frogamic and open one.

A few comments I have:
- I'd say defaulting to unified images is not a great idea, since it takes a lot more space
- maybe splitting this in two options would be better, the secure boot option requiring to enable the unified images option?
- a nice to have would be an option to build efitools' LockDown.efi with the user's certificates and add it to the boot menu
