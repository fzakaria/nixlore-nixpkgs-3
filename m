From: "lloydhazlett" <lloydhazlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spideroak-7.0.1 no longer builds
Date: Thu, 22 Mar 2018 21:53:59 +0000
Message-ID: <37629.c375470191@nixpkgs.nixlore.dev>
In-Reply-To: <37629@nixpkgs.nixlore.dev>
References: <37629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37629#issuecomment-375470191
X-GitHub-Login: lloydhazlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goertzenator Well, that didn't take long :disappointed:

I did ask SpiderOak to make newer versioned downloads available and received a reply 11th March:

>  I'm sorry to report that a new build process that we have implemented puts former builds on our internal network and are not publically available. We did consider the difficulty that this will cause package builders, and looked for a way to accommodate that, but unfortunately we were not able to come up with a way to do that within our new build process.
>
> We can provide you with any particular prior version you need, but I recognize that is not what you and other package builders need. Sorry for the bad news. As a Linux user myself I wish there were something I could do to help.
>
> You didn't ask, but I will mention that any version prior to our current 7.0.1 does not ship with our current cert and for that reason will no longer be fully functional. So at least for today everyone ought to be building and running our current 7.0.1. That doesn't address your long term need however.

Having looked at what approach the [Arch spideroak package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=spideroak-one) takes, it seems they have the same problem.

I can submit a PR to update the hashes and bump the version, but I'm not sure if there's a better way to address this long term if SpiderOak won't resume publishing versioned downloads.
