From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Tue, 09 Jul 2019 16:58:37 +0000
Message-ID: <64462.c509723678@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#issuecomment-509723678
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would squash all the commits (`git rebase -i ...` is what I usually prefer), but your diff LGTM.

Your PR title should have the package name, so 'pythonPackages.pydot_ng: fix graphviz path', and your commit message should be something along those lines as well. Here's a good example of a python package fix #64445
