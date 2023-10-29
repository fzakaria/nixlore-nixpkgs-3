From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Sun, 29 Oct 2023 12:11:26 +0000
Message-ID: <63708.c1784087060@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-1784087060
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALHP repository isn't compatible with NixOS if that's the question

But if you're wondering if ALHP is an alternative to CachyOS then yes. You can actually use CachyOS repositories in a existing Arch Linux installation (check their wiki) and it's even possible to use both ALHP and CachyOS simultaneously (by placing one above the other to select priority in /etc/pacman.conf and leaving Arch Linux repositories at the bottom as fallback). I personally prefer just using CachyOS as it offers Clear Linux optimizations, LTO, O3, v4/v3/v2 and I found it to be more stable / less prone to breakage vs only using ALHP (but that's off-topic so let's not discuss it further 🙂).

I [hacked together a OSTree](https://github.com/GrabbenD/ostree-utility) setup using Dockerfiles meaning I can have a imperative system, rollbacks AND optimized packages :heart:
