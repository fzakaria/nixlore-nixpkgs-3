From: "alpernebbi" <alpernebbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 14:28:25 +0000
Message-ID: <45061.c413215028@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413215028
X-GitHub-Login: alpernebbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, upstream author here. I merged the relevant patch ([`7fb27a5` in my repo](https://github.com/alpernebbi/git-annex-adapter/commit/7fb27a5a6407bd61a0fc5ccbbb194b1625418623)).

The darwin build fails probably because I (wrongly) assumed everything would have [`rev`](https://manpages.debian.org/unstable/util-linux/rev.1.en.html) and ran a test with it. Let me fix it real quick.

Edit: I've committed [`0b60b45`](https://github.com/alpernebbi/git-annex-adapter/commit/0b60b4577528b309f6ac9d47b55a00dbda9850ea) which should fix it (but I can't test it right now).
