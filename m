From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Can rustc use `llvm_latest` instead of `llvm9`?
Date: Thu, 14 May 2020 22:21:05 +0000
Message-ID: <87847.c628916269@nixpkgs.nixlore.dev>
In-Reply-To: <87847@nixpkgs.nixlore.dev>
References: <87847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87847#issuecomment-628916269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so maybe best to wait?

Thanks for the quick reply :). https://github.com/rust-lang/rust/pull/67759 is the answer to my question - it certainly won't worth the risk. I've subscribed to that issue and I hope I'll remember after it'll merge to make sure our `rustc` is using `llvm_latest` or `llvm_10`.

Thanks!
