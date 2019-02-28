From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: fix Google Calendar synchronization
Date: Thu, 28 Feb 2019 15:25:50 +0000
Message-ID: <56520.c468314348@nixpkgs.nixlore.dev>
In-Reply-To: <56520@nixpkgs.nixlore.dev>
References: <56520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56520#issuecomment-468314348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the down vote? I'm really interested in your opinion—did I make a mistake?

You didn't make a mistake. It's just that I'm not sure if we should force this patch down the throat of every NixOS user given that you admit not to be familiar with the code and given that the code seems to deal with certificate validation.
This patch seems rather easy to find and aplly using `overrideAttrs` for everyone with the problem.

PS: I admit I'm also not the biggest fan of patches to make proprietary services that aren't standards-compliant work.
