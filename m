From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubash: 1.5.1 -> 1.5.7
Date: Fri, 18 Dec 2026 10:02:11 +0000
Message-ID: <597612.r6408403861@nixpkgs.nixlore.dev>
In-Reply-To: <597612@nixpkgs.nixlore.dev>
References: <597612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597612#pullrequestreview-6408403861
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran i686, x86 and aarch64 MinGW cross builds, the only problem I ran into `Link fails: libgcc_eh.a undefined refs to _MCF_once_wait_slow / _MCF_mutex_* (mcfgthreads)` which https://github.com/NixOS/nixpkgs/pull/573992 fixes this.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
