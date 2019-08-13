From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass "exclude" args to mksquashfs for storage-deficient devices
Date: Tue, 13 Aug 2019 09:13:23 +0000
Message-ID: <42795.c520756435@nixpkgs.nixlore.dev>
In-Reply-To: <42795@nixpkgs.nixlore.dev>
References: <42795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42795#issuecomment-520756435
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say, this is pretty niche usecase. My PR https://github.com/NixOS/nixpkgs/pull/52967/files is merged, so workaround using `comp` argument can be used instead.

I regret now I've named the argument so narrow-scoped... It should have been called `extraSquashfsArgs`... But it should work here.
