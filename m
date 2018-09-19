From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Wed, 19 Sep 2018 19:21:36 +0000
Message-ID: <46773.r156982134@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#pullrequestreview-156982134
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay to merge right now (not sure if it should be master or staging though). Discussing with @ericson2314 how we can do this everywhere - it gets a little complicated because now we need some kind of a wrapper to hold what the targeted system is, previously we reused the same thing every time. Anyway, it's used in other places already so should be okay.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
