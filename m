From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09] libvpx: add patches for CVE-2019-9232, CVE-2019-9325, CVE-2019-9371, CVE-2019-9433
Date: Sun, 01 Dec 2019 17:36:18 +0000
Message-ID: <74751.c560135126@nixpkgs.nixlore.dev>
In-Reply-To: <74751@nixpkgs.nixlore.dev>
References: <74751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74751#issuecomment-560135126
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some questions on whether this already fixes all 4 of the CVEs or only the first two, over at [#60826 (comment)](https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-560133391)

OK updated, I have checked that according to Debian all 4 CVEs listed are fixed by those patches.

Remaining is only what's fixed by

> [webmproject/libvpx@0681cff](https://github.com/webmproject/libvpx/commit/0681cff1ad36b3ef8ec242f59b5a6c4234ccfb88) - vp9: fix OOB read in decoder_peek_si_internal

Is that also one of the CVEs?
