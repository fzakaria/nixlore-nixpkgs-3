From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 23:55:40 +0000
Message-ID: <64703.c511161855@nixpkgs.nixlore.dev>
In-Reply-To: <64703@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#issuecomment-511161855
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NefixEstrada If you're familiar with rewriting git history I mean you should rewrite the history of this PR such that the change you made to `maintainers/maintainer-list.nix` should be a single commit, before the commit adding the package and service. The other 2 commits can be squashed into a single commit.

If you're not familiar with this git workflow please read up on git history rewriting and feel free to ask if you have any questions.
