From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mythes: Remove spurious dependency on ncurses
Date: Sat, 08 Dec 2018 17:42:34 +0000
Message-ID: <51489.c445476575@nixpkgs.nixlore.dev>
In-Reply-To: <51489@nixpkgs.nixlore.dev>
References: <51489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51489#issuecomment-445476575
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just fix hunspell's `.la` files with `pruneLibtoolFiles` as that's the root cause of the issue.
