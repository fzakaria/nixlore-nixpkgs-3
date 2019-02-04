From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ndppd module: refactor and fix
Date: Mon, 04 Feb 2019 22:26:29 +0000
Message-ID: <55122.c460438128@nixpkgs.nixlore.dev>
In-Reply-To: <55122@nixpkgs.nixlore.dev>
References: <55122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55122#issuecomment-460438128
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed yesterday, the module is actually backwards-compatible and is hence backportable. I confirmed this by building a simple NixOS VM network (as done in the test) and didn't encounter any behavioral differences after backporting the commits from this PR.

Now backported as 43d2810d73e93542fd2e9305def86e4a8fa9beb3, b9d797fb44606eefb5a83621ad81c359f778e839, 961794963b539c53a4c20dc70e37df86558799ad, 38a99219f3cbf45d6a2c8b6d58cd4eaf9ce1af13
