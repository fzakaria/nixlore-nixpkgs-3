From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Tue, 14 Aug 2018 22:05:06 +0000
Message-ID: <45013.c413031387@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413031387
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, didn't know about that one. Probably that is the one that started the standard. I always thought the first one was proprietary for some reason.

Apparently [this](https://github.com/xianyi/OpenBLAS/issues/1641) is the upstream issue that caused debian to temporarily switch to atlas. You could try if downgrading openblas to 0.3.1 fixes the issue.

Edit: actually [this](https://trac.sagemath.org/ticket/26052) is upstream
