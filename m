From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support AMD Radeon RX 480 Polaris
Date: Fri, 26 Aug 2016 05:54:53 +0000
Message-ID: <17991.c242636900@nixpkgs.nixlore.dev>
In-Reply-To: <17991@nixpkgs.nixlore.dev>
References: <17991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17991#issuecomment-242636900
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LLVM 3.9 seems planned to be released within days; switching mesa might be easy, if it "just works", even in time for 16.09.

Yes, its planned for [next week](http://lists.llvm.org/pipermail/llvm-dev/2016-August/104077.html) now.  Right now I'm trying to build lldb.  I just hope we don't into problems as we had with LLVM 3.7 (#11467).

> Why should one put "modesetting" among the drivers? Just for a fallback if it goes wrong?

Thanks for the pointer! I was using the config suggested in #17682, and was happy that it worked at all.  Apparently neither modesetting nor the extra firmware are necessary.
