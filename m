From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] singular: 4.1.1p2 -> 4.1.1p3
Date: Tue, 21 Aug 2018 21:20:53 +0000
Message-ID: <45439.c414825650@nixpkgs.nixlore.dev>
In-Reply-To: <45439@nixpkgs.nixlore.dev>
References: <45439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45439#issuecomment-414825650
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great :)

I just pinged you in case you because you are a maintainer. In case you care and/or have an opinion about the change. It is fine if you don't.

I generally prefer to go through PRs. In this case especially because I need ofBorg to see if the tests fail on other platforms. So I'll keep this open until the cddlib issue is resolved.

I already did a lot of `git bisect skip` hoping that I can get around the huge rebuilds but it looks like I'll just have to wait for them.
