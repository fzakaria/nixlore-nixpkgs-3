From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.4 -> 2.2.6
Date: Mon, 15 Jul 2019 18:01:43 +0000
Message-ID: <64814.r261983653@nixpkgs.nixlore.dev>
In-Reply-To: <64814@nixpkgs.nixlore.dev>
References: <64814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64814#pullrequestreview-261983653
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` fails to build hydra, but hydra is broken on master
diff LGTM
guile binary seems to work

according to https://lists.gnu.org/archive/html/guile-devel/2019-06/msg00059.html this fixes regressions introduced in 2.2.5

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
