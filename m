From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Thu, 04 Jan 2018 03:06:11 +0000
Message-ID: <33414.c355188209@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-355188209
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should track the spectre patches as they are released.
Updates for [chromium](https://sites.google.com/a/chromium.org/dev/Home/chromium-security/ssca) and [Firefox](https://blog.mozilla.org/security/2018/01/03/mitigations-landing-new-class-timing-attack/) should come soon.

Update:
People are working on a series of patches to mitigate spectre called "retpoline".
Links for: [kernel](https://lkml.org/lkml/2018/1/4/174), [LLVM](https://reviews.llvm.org/D41723) and [GCC](http://git.infradead.org/users/dwmw2/gcc-retpoline.git/shortlog/refs/heads/master).
