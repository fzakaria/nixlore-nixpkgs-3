From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghcHEAD: minor fixes for musl, cross
Date: Mon, 25 Jun 2018 20:58:02 +0000
Message-ID: <42585.c400093161@nixpkgs.nixlore.dev>
In-Reply-To: <42585@nixpkgs.nixlore.dev>
References: <42585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42585#issuecomment-400093161
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC makes a 32-core builder look like a raspberryPi building LLVM. :stuck_out_tongue: 

I'm also building without the `useLLVM` change (last one) just to be sure it's indeed needed as it is with the others, although I fully expect it will be.

----

EDIT: yep build w/o useLLVM fix failed, woohoo that didn't take too long :).
