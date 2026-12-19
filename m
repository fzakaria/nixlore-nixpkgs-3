From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchPpdFilesHook: patch every element of ppdFileCommands
Date: Sat, 19 Dec 2026 08:06:15 +0000
Message-ID: <602081.r6422461174@nixpkgs.nixlore.dev>
In-Reply-To: <602081@nixpkgs.nixlore.dev>
References: <602081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602081#pullrequestreview-6422461174
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built `pkgs.foomatic-db{,-ppds{,-withNonfreeDb}}` after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/602081/commits/fb6f669a287c6bd104da5a990c3adaa781bf2ea2) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6).  The result is bit-wise identical with what I get without the commit.  I wholeheartedly approve.

Once this is merged, I'll un-draft [a follow-up](https://github.com/NixOS/nixpkgs/pull/604566) that removes [a workaround](https://github.com/NixOS/nixpkgs/commit/bd69b9f65208031dcc2dd12aae6049673fb646c0) in `pkgs.foomatic-db{,-ppds}` that becomes unnecessary with the pull request at hand.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
