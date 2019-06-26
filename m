From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 26 Jun 2019 11:36:39 +0000
Message-ID: <43795.c505837475@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-505837475
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some semi-related news: Google is writing new libc targeted at static linking:

https://lists.llvm.org/pipermail/llvm-dev/2019-June/133269.html

> support static non-PIE and static-PIE linking
>
> There are also few areas which we do not intend to invest in at this point:
> Implement dynamic loading and linking support.

Looks like the [claims that static linking is dead on GNU systems](https://stackoverflow.com/questions/3430400/linux-static-linking-is-dead) are becoming more and more untrue (so I've posted my own [answer](https://stackoverflow.com/questions/3430400/linux-static-linking-is-dead/56771892#56771892) there now :slightly_smiling_face:).
