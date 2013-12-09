From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix includedir setting
Date: Mon, 09 Dec 2013 23:35:14 +0000
Message-ID: <1343.c30185779@nixpkgs.nixlore.dev>
In-Reply-To: <1343@nixpkgs.nixlore.dev>
References: <1343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1343#issuecomment-30185779
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch should go into `stdenv-updates` because it, well, it changes stdenv. I tried to apply it to the branch, but the patch doesn't work as-is.

@bjornfor, would you mind re-basing this patch relative to `stdenv-updates`?
