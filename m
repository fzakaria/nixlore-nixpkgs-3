From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Mon, 17 Nov 2014 08:37:00 +0000
Message-ID: <4981.c63273713@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981#issuecomment-63273713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, I suspect even a passphrase of 10-15 characters can be brute-forced relatively easily, once you can get the private key, and for physical-access security you rather need screen locking and home encryption. But I know little about security.

Maybe people would desire some "hardened" flag for configuration.nix, which would choose more careful defaults in security-related options. (Alternative: it could be done by importing a profile.)
