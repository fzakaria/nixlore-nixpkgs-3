From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: fix Google Calendar synchronization
Date: Thu, 28 Feb 2019 21:01:07 +0000
Message-ID: <56520.c468436590@nixpkgs.nixlore.dev>
In-Reply-To: <56520@nixpkgs.nixlore.dev>
References: <56520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56520#issuecomment-468436590
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we should force this patch down the throat of every NixOS user given that you admit not to be familiar with the code and given that the code seems to deal with certificate validation.
> This patch seems rather easy to find and aplly using `overrideAttrs` for everyone with the problem.

OK, you're probably right there.

> PS: I admit I'm also not the biggest fan of patches to make proprietary services that aren't standards-compliant work.

I agree with that. I hate to still have to use Google Calendar (but I cannot—yet—change that).
