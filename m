From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Fri, 18 Aug 2017 19:35:36 +0000
Message-ID: <28376.c323442663@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-323442663
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR Looks good but i recommend to squash the three commits into one which introduces the new feature and bumps the version number or rewrite the commits into:
1. Version bump "nghttp2: 1.20.0 -> 1.24.0"
2. Introduction of the new feature "nghttp2: add enableApp"

The commit messages should be in accordance with the CONTRIBUTING document.
I am looking forward for the nghttp2 module PR 👍
