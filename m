From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Fri, 08 Oct 2021 12:20:26 +0000
Message-ID: <42127.c938598284@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-938598284
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just chiming in that this is important to me too. I have laptops that I would love to put NixOS on, but can't, because I need to keep Secure Boot enabled. Secure Boot is not going away and can't be ignored indefinitely... it's a little sad to see this issue still unresolved 3 years later.

There is this solution https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-894797193 that is ready. I use it on my laptop and it seems to me like the most straightforward solution to the problem : it signs unified kernel images at activation time, like described in Arch Wiki.

> This issue is the first step of that big plan, it'd just be a shame if we still couldn't use secure boot at all in 3 years because we're too busy implementing some cutting edge initrd module system :)

It would be great to have some information about @grahamc implementation to know if it would be worth merging @frogamic solution right now.
