From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.44.15 -> 2.46.0
Date: Mon, 30 Sep 2019 15:34:20 +0000
Message-ID: <70061.c536618448@nixpkgs.nixlore.dev>
In-Reply-To: <70061@nixpkgs.nixlore.dev>
References: <70061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70061#issuecomment-536618448
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, as far as I'm aware you'll have to something like move your branch on top of the merge-base of the new and old target branch, force push, change target branch, and then rebase and force push again if you want a newer parent. :laughing:
