From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Mon, 14 Jan 2019 01:59:14 +0000
Message-ID: <53717.c453886695@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#issuecomment-453886695
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote an expression for this, but it's less polished than yours, so I'm recommending yours be merged instead.
Builds and runs with nix with Gentoo. Might be a good idea to pin specific versions because the last commit was in February, and the last release with a few months before that, the maintainer(s) may not be keeping up with the libraries it uses.
