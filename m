From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Tue, 08 Aug 2023 14:52:11 +0000
Message-ID: <49862.c1669775130@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1669775130
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so now that #245388 and #247501 are merged and the first couple of commits of this are digested in #247527 I can show off the new implementation. Now it can do what @infinisil, @edolstra, and many of the users want (the default), what would most developers want, and an extreme version of that, which was my original idea, which I want.
