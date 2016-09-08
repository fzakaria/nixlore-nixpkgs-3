From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sphinx: 1.3.6 -> 1.4.6
Date: Thu, 08 Sep 2016 18:17:35 +0000
Message-ID: <18170.c245689816@nixpkgs.nixlore.dev>
In-Reply-To: <18170@nixpkgs.nixlore.dev>
References: <18170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18170#issuecomment-245689816
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, sphinx has lots of rev-deps, several are currently failing (without this PR).

Wish: Have Hydra build PRs so that we can easily see the _change_ in build breakage per PR. Travis CI (or local build) only answers the question whether the current state works or not. It's difficult to judge whether merging increases or decreases nixpkgs quality.
