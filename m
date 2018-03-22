From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.lpeg: 0.12 -> 1.0.1
Date: Thu, 22 Mar 2018 03:40:33 +0000
Message-ID: <37501.c375169646@nixpkgs.nixlore.dev>
In-Reply-To: <37501@nixpkgs.nixlore.dev>
References: <37501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37501#issuecomment-375169646
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to freeze the (small) lua updates ?
I hope to get my lua PR https://github.com/NixOS/nixpkgs/pull/33903 ready for review/merging this week-end or next week (with a nox-review successful) but these PRs create merge conflicts and then I have to rebuild to check everything still works (and it's slow on my machine). My PR also updates these packages as it generates them from the luarocks Database (similar to the haskell generated packages).
