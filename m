From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert grub update, grub 2.04 -> 2.02
Date: Tue, 21 Apr 2020 22:00:34 +0000
Message-ID: <85704.c617436371@nixpkgs.nixlore.dev>
In-Reply-To: <85704@nixpkgs.nixlore.dev>
References: <85704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85704#issuecomment-617436371
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe @disassembler and I addressed in the go/no-go meeting that we can't do a revert because it will be indefinite.
> 
> @worldofpeace why can't we stick to 2.02 indefinitely? (or until the bug is resolved upstream)

Because that's just a terrible practice to do in any infrastructure. Just not use something indefinitely because it has a bug. I hope that doesn't come off too negative :joy_cat: but I see this to be true.
