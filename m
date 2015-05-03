From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mozc, a Japanese input method from Google.
Date: Sun, 03 May 2015 07:09:04 +0000
Message-ID: <7104.c98446984@nixpkgs.nixlore.dev>
In-Reply-To: <7104@nixpkgs.nixlore.dev>
References: <7104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7104#issuecomment-98446984
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since mozc has now moved to github, I've changed the derivation to build directly from github, without using the debian source packages--as far as I can tell most bundled dependencies are not necessary for a desktop build.  However they now [depend on clang](https://code.google.com/p/mozc/issues/detail?id=276).

Unfortunately, there are no releases made from the git repository yet, so this is a build of the current git revision.
