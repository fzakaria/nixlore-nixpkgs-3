From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Wed, 06 Nov 2019 13:57:26 +0000
Message-ID: <71684.c550320167@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-550320167
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But... python does not look an improvement at all, it differs from perl only in syntax, 

That's untrue, the major difference is that nowadays Python is on the top of the list of popular languages, so probably millions more are capable of contributing easily. 

> Even nodejs seems favorable than python.

That could be argued, but it's least designed language of the popular ones we have.

> scala + monix,

Well scala is used in very specific settings, so that way I'd actually prefer perl since it's more approachable.

I think you're forgetting that any NixOS developer should be able to write these tests.
