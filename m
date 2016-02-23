From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.flask_migrate: init at 1.7.0
Date: Tue, 23 Feb 2016 10:32:25 +0000
Message-ID: <13366.c187644324@nixpkgs.nixlore.dev>
In-Reply-To: <13366@nixpkgs.nixlore.dev>
References: <13366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13366#issuecomment-187644324
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested with all version except `pypy`. I fail to build `pypy` itself on my machine (and takes ages). I did however cherry-picked my commits on top of the unstable channel (which provides hydra cache for pypy) and it builds / tests fine.
