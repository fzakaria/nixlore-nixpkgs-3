From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Sat, 31 Oct 2026 15:13:48 +0000
Message-ID: <567181.c6545229822@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#issuecomment-6545229822
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031151348.5LKANGqllofEgGBGd6_4vILHDpzv1rg65jUGZfzErd4@z>

Just to make sure, I built passthru.tests as well as `grub2_ieee1275 grub2_efi grub2_xen grub2_light grub2_xen_pvh`
once more. Everything built without issues.

I'm not sure though whether this PR is acceptable for merging atm due to the feature freeze, especially if staging-nixos will be merged into master once more before branch-off. (not sure about that, haven't really interacted with staging-nixos that often myself)

@whispersofthedawn what do you think?
