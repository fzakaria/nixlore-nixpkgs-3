From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix taffybar on GHC 7.10
Date: Thu, 09 Apr 2015 20:33:27 +0000
Message-ID: <7161.c91348807@nixpkgs.nixlore.dev>
In-Reply-To: <7161@nixpkgs.nixlore.dev>
References: <7161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7161#issuecomment-91348807
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Considering that HStringTemplate-0.8.3 is (at least in part) meant to fix the build on GHC 7.10, and HStringTemplate-0.7.3 doesn't build at all GHC 7.10, I don't see any harm in committing this as is.

If you feel that merging this isn't acceptable for any reason, feel free to revert it.
