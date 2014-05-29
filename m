From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Haddocks with source hyperlinks unless doHscolour is false
Date: Thu, 29 May 2014 10:44:34 +0000
Message-ID: <2767.c44519926@nixpkgs.nixlore.dev>
In-Reply-To: <2767@nixpkgs.nixlore.dev>
References: <2767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2767#issuecomment-44519926
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see two new failing packages but they are both an ancient Haddock
> version (2.9 and 2.7 for GHC 7.0.x and 6.x!). Can we simply remove those
> from nixpkgs or is there still a use case for them?

We are actually quite proud of the fact that Nixpkgs supports all major
GHC releases down until 6.10.4. This is a unique feature of Nix, and I
don't think any other distribution can make such a claim.
