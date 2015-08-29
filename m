From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 17:10:30 +0000
Message-ID: <9526.c136010001@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136010001
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that calling gcc with -pthread (c.f. -lpthread) already sets this up appropriately.

I don't think it will on NixOS. If `librt` is not required for pthreads, though, then that's not an issue.
