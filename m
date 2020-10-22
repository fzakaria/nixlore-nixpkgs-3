From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Thu, 22 Oct 2020 05:42:20 +0000
Message-ID: <70474.c714243381@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-714243381
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome @yurrriq!
I have been working on identifying patches and workarounds that are no longer required for SageMath 9.2.rc3. Thanks to @timokau and upstream developers, I guess only a handful of them will be kept, unless I find new pitfalls.
I will publish my WIP branch, including patches to other packages for this moment due to build failures, this weekend so that you can review if you want.
