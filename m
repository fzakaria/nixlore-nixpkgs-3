From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm_39: fix on darwin
Date: Sat, 24 Sep 2016 10:08:49 +0000
Message-ID: <18907.r1432625@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907#pullrequestreview-1432625
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I prefer to inherit specific darwin derivations into the callPackage scope, instead of using the `darwin` attribute directly.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
