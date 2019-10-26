From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix binutils on darwin when cross compiling
Date: Sat, 26 Oct 2019 06:25:28 +0000
Message-ID: <68399.c546574888@nixpkgs.nixlore.dev>
In-Reply-To: <68399@nixpkgs.nixlore.dev>
References: <68399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68399#issuecomment-546574888
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw you can do `git fetch upstream && git rebase --onto $(git merge-base upstream/master upstream/staging) HEAD~1` (or so) before switching braches to not have all kinds of commits added and pinging all the people :)
