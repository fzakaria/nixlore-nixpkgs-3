From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make efivarfs read-only by default
Date: Thu, 16 Aug 2018 15:58:38 +0000
Message-ID: <12697.c413595987@nixpkgs.nixlore.dev>
In-Reply-To: <12697@nixpkgs.nixlore.dev>
References: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697#issuecomment-413595987
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch (from triage too) On a (18.03) machine efivarfs appears to still be mounted read-write, so I'd guess this isn't solved yet? Unless the gist posted by @copumpkin was actually a commit to the linux kernel, but I can't find either 3f5e3bdb or “Block most UEFI” in my local clone.

So I'd say this is still an ongoing issue, that has seen rough consensus in favor of making `efivarfs` read-only (to which I adhere)?
