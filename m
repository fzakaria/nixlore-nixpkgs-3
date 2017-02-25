From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd lacks crypto module?
Date: Sat, 25 Feb 2017 10:56:57 +0000
Message-ID: <23166.c282476575@nixpkgs.nixlore.dev>
In-Reply-To: <23166@nixpkgs.nixlore.dev>
References: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166#issuecomment-282476575
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, not things get funny: I tried to rebuild my system with the kernel not set to `linuxPackages_latest`, but `linuxPackages_4_9` and things work as expected.

Could it be that the kernel configuration changed and things are not longer included? But that could almost not be, as the kernel is not even loaded at that point - is it?

---

Pinging kernel people here: @shlevy @NeQuissimus @fpletz
