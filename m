From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang_35 doesn't build with nixpkgs head
Date: Wed, 03 Aug 2016 15:53:48 +0000
Message-ID: <15974.c237280096@nixpkgs.nixlore.dev>
In-Reply-To: <15974@nixpkgs.nixlore.dev>
References: <15974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15974#issuecomment-237280096
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Clang 3.5 is required for running the Terra compiler, so removing Clang 3.5 does have wider ranging repercussions.

Interesting. I wonder why they're stuck on such an old version. I wonder if there were JIT regressions.
