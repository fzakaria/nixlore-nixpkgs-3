From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix x509-system on mojave
Date: Tue, 02 Oct 2018 20:09:22 +0000
Message-ID: <47676.c426412486@nixpkgs.nixlore.dev>
In-Reply-To: <47676@nixpkgs.nixlore.dev>
References: <47676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47676#issuecomment-426412486
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't backport the Mojave changes to 18.03 yet, but yeah keeping this there is fine since fixing it properly would imply pulling in a significant amount of stdenv/sdk changes.
