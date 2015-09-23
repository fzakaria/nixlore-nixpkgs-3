From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Wed, 23 Sep 2015 05:33:41 +0000
Message-ID: <9983.c142498717@nixpkgs.nixlore.dev>
In-Reply-To: <9983@nixpkgs.nixlore.dev>
References: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983#issuecomment-142498717
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same error with llvm 3.7, mesa 10.6.8, and the patch I've mentioned earlier.
I'm not sure what to do here, and if the error is qemu-specific - can we force not using some features in llvmpipe (only for the test), or even disable this test for mesa 10?
