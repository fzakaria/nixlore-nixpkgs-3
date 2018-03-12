From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Mon, 12 Mar 2018 15:32:23 +0000
Message-ID: <36721.c372351960@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-372351960
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW it would be good to fix us codeo-owners being pinged. My guess is this happens when you change the target branch and rebase; unfortunately there is no way to do both of those atomically. Perhaps the solution isn't worth it, but you could temporary try to rebase onto master and staging's last common ancestor so its a one-commit PR in either direction.
