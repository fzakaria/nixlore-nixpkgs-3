From: "velovix" <velovix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Refactor to generic builder
Date: Fri, 23 Feb 2018 21:38:55 +0000
Message-ID: <35381.c368145963@nixpkgs.nixlore.dev>
In-Reply-To: <35381@nixpkgs.nixlore.dev>
References: <35381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35381#issuecomment-368145963
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your concerns @Mic92 and I'm a sucker for Go proverbs, but I feel like the good outweighs the bad here. It expresses to readers that Go 1.9 and 1.10 are built in largely the same way.

If Go 1.11 requires a significantly different build process, then I don't think that will be a problem. At that point, we'll have removed 1.9 anyway (hopefully) and so this code will end up back in the Go 1.10 expression instead of as a generic expression. If we end up having to maintain 1.9, 1.10, and 1.11 this might get unwieldy, but we can revisit this at that time.
