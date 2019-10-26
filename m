From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Sat, 26 Oct 2019 14:36:15 +0000
Message-ID: <71575.c546608510@nixpkgs.nixlore.dev>
In-Reply-To: <71575@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-546608510
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has the `10.rebuild-linux: 2501-5000` tag. Would it be better to go into staging?

I've force-pushed a slightly reworked version of the patch that keeps the original order of `buildInputs`, so that on non-musl, this should not create any changes.
