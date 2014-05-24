From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission: Update from 2.82 -> 2.83 + fixes
Date: Sat, 24 May 2014 11:49:34 +0000
Message-ID: <2719.c44084975@nixpkgs.nixlore.dev>
In-Reply-To: <2719@nixpkgs.nixlore.dev>
References: <2719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2719#issuecomment-44084975
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That assumes you want to cherry-pick the whole feature branch. What if the feature branch is big and you want to cherry pick _one_ commit, e.g. the one that updates a package to its latest stable version?

All I'm saying is that we should _try_ to keep every commit building. It's not the end of the world if we miss sometimes.
