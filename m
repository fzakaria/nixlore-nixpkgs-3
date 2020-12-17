From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Thu, 17 Dec 2020 13:47:29 +0000
Message-ID: <5829.c747448590@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-747448590
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to add that recent Ubuntu live had the same issue on my old laptop. `nomodeset` didn't work, `videoinfo` shows no modes either. All of this happens in `grub-efi` which doesn't have all options available afaiu (I am new to the grub world). I succeeded booting an Ubuntu 12 finally but no NixOS.
