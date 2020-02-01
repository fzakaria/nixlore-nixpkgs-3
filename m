From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sat, 01 Feb 2020 14:01:00 +0000
Message-ID: <66528.c581032929@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-581032929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that there's glibc-2.31 released today (https://sourceware.org/ml/libc-announce/2020/msg00001.html).

I fairly doubt that this will make it into 20.03 which is why I won't push the bump onto this branch. I have some stuff locally that I'll push today and wait for the llvm changes being in staging to merge those onto this branch as well.

The biggest problem atm is texlive which is also broken on staging, so most likely not our problem. If everything goes smoothly and someone pushes freshly built bootstrap tools to our binary cache, we **may** be able to finish this before the feature freeze :)
