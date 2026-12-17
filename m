From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add mkIntOption, mkStrOption, mkStrListOption
Date: Thu, 17 Dec 2026 17:43:37 +0000
Message-ID: <603819.c7815056181@nixpkgs.nixlore.dev>
In-Reply-To: <603819@nixpkgs.nixlore.dev>
References: <603819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603819#issuecomment-7815056181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this. They save a few words of typing at the cost of a larger library, more to read, more to load, more to evaluate, without any new functionality.
It doesn't clear the [Fairbairn threshold](https://wiki.haskell.org/Fairbairn_threshold).
