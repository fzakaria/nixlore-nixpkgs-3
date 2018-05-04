From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm5: 5.0.1 -> 5.0.2
Date: Fri, 04 May 2018 19:37:31 +0000
Message-ID: <39979.c386711073@nixpkgs.nixlore.dev>
In-Reply-To: <39979@nixpkgs.nixlore.dev>
References: <39979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39979#issuecomment-386711073
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha, you know I have! https://github.com/dtzWill/nixpkgs/tree/update/llvm-6-default (think created that shortly after LLVM6 was in-tree, so it's a bit old)

I forget if I found any problems, though.

It would save rebuilds to move to 6 directly instead of 5.0.2.  6.0.1 is due in a month or so, but usually point releases are easy: no breakage, just the rebuilds.
