From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Sun, 10 Sep 2017 12:54:31 +0000
Message-ID: <28635.c328340891@nixpkgs.nixlore.dev>
In-Reply-To: <28635@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#issuecomment-328340891
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might also be worth looking into using the dmd-cxx branch that they are maintaining a little bit. This thread mentions it in the context of the new GCC build issue: http://forum.dlang.org/post/mailman.4916.1500319853.31550.dlang-internal@puremagic.com

Thanks, thats very valuable information.
I will try to fix it this way in a future PR. I also always wondered how they used 2.068.2 as the bootstrap version because it contains idgen in D. That information is in that thread too.
