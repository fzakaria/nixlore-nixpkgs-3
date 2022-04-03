From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Sun, 03 Apr 2022 23:19:11 +0000
Message-ID: <72401.c1086971316@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-1086971316
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #164943 has been merged. Can this be closed?

That PR implements this as an opt-in, and doesn't fully implement everything the old initramfs is capable of yet. It'll take more work to get to an actual systemd-in-initramfs, but it's a very, very good first step :)

Not sure if this can be closed, but I think it should perhaps be replaced. I feel like there should be a tracking issue for an actual full conversion that also includes a list of things that are still missing. This issue has become a bit chaotic over the years, and hardly tracks the original work anymore.
