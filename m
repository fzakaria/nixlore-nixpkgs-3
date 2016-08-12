From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Fri, 12 Aug 2016 07:38:39 +0000
Message-ID: <17670.c239381225@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-239381225
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems to build consistently on my machine though... I wonder what's up with Travis.

Waiting for @mbrock to try it out.

**Edit:** Just realized I had to turn off sandboxing for it to build, because otherwise I got messages to the effect of "couldn't find host github.com" --- some kind of DNS configuration problem, I suppose...?
