From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsnap: init at 2.0.0-beta3
Date: Fri, 17 Jan 2020 10:51:10 +0000
Message-ID: <70234.c575576470@nixpkgs.nixlore.dev>
In-Reply-To: <70234@nixpkgs.nixlore.dev>
References: <70234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70234#issuecomment-575576470
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the distinction here with being called `zfsnap2` and `zfsnap`?

zfsnap2 was a rewrite of zfsnap1 and has different cmdline options. See https://github.com/zfsnap/zfsnap/blob/master/README.md

Debian has zfsnap version 1.11 https://packages.debian.org/search?keywords=zfsnap
and I wanted to avoid confusion with this.

> I pushed an update to the packaging of this to be more standard. Can you test this updated version to make sure it works for you? If it does we can merge this.

Thanks a lot for your work, I'll take this as new template. Taking zfs from PATH is reasonable, and I did not know installShellFiles yet.

Tests look good! :+1:

I'll force-push again to remove the busybox whitespace-removal in all-packages.nix, which, although good to do, does not belong to this PR.
