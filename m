From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Sun, 31 Aug 2014 13:02:29 +0000
Message-ID: <2449.c53987249@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-53987249
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't know about that feature. Nice.

Anyways, the kernel should be copied if it doesn't reside on the same
partition as /boot.

2014-08-31 14:55 GMT+02:00 Michael Raskin notifications@github.com:

> > Isn't the store needed to boot?
> 
> So is /tmp and /var/log
> 
> I have them all separate and just set neededForBoot=true; in
> configuration. Stage 1 mounts them just fine.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-53987081.
