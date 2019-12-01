From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09] libvpx: add patches for CVE-2019-9232, CVE-2019-9325, CVE-2019-9371, CVE-2019-9433
Date: Sun, 01 Dec 2019 17:51:31 +0000
Message-ID: <74751.r324953338@nixpkgs.nixlore.dev>
In-Reply-To: <74751@nixpkgs.nixlore.dev>
References: <74751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74751#pullrequestreview-324953338
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have double-checked that the changes in here are the same as in Debian and that they are intended to fix the 4 CVEs involved.

I have not double-checked whether Debian's changes are sensible or if they are fully equivalent to the upstream (non-backport) commits listed in https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-560133391

Reviewed-by: nh2 <nh2@users.noreply.github.com>
