From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql module: Use the default superuser username
Date: Sat, 15 Mar 2014 17:30:12 +0000
Message-ID: <1742.c37732093@nixpkgs.nixlore.dev>
In-Reply-To: <1742@nixpkgs.nixlore.dev>
References: <1742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1742#issuecomment-37732093
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is reasonable behavior, and it won't break anything currently using `root` as the `initdb` only runs once. Feel free to revert or ask me to if this causes a problem.
