From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Sun, 13 Sep 2015 19:38:27 +0000
Message-ID: <9815.c139911704@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-139911704
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I believe LLVM 3.7 is needed to get Nix working on OS X 10.11 due to changes Apple made to nullable and generics in its system headers [1]. I was trying to get LLVM 3.7 working in my fork but didn't really know what I was going, so this will be very helpful. 

[1] https://code.google.com/p/chromium/issues/detail?id=499448
