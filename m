From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melonloader-installer: 4.4.0 -> 4.4.1, modernize, dotnet 9 -> 10
Date: Fri, 25 Dec 2026 06:03:01 +0000
Message-ID: <607034.r6504841275@nixpkgs.nixlore.dev>
In-Reply-To: <607034@nixpkgs.nixlore.dev>
References: <607034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607034#pullrequestreview-6504841275
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225060301.cJpfvUBogfxirZgwTx3dY52Meix4tgcrBptZlXWd4XY@z>

Approved.

Seems good! The package correctly built and launched on my machine. I don't have a game I can test it on, but it compiling is enough for me at the moment. It also just happily runs on AArch64, and they officially support it in the project no less, so as part of the version update and modernizing, I can add the supported platform.

If you have it easy at hand, would you mind pointing me to a resource for how to incorporate `finalAttrs`? I'm aware it's a thing, but not much beyond that. No worries if not, and thank you for the PR!

Reviewed-by: WillemToorenburgh <WillemToorenburgh@users.noreply.github.com>
