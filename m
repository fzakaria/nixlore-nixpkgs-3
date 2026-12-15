From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: 1.3.0 -> 1.3.1
Date: Tue, 15 Dec 2026 19:18:49 +0000
Message-ID: <602591.c7746885048@nixpkgs.nixlore.dev>
In-Reply-To: <602591@nixpkgs.nixlore.dev>
References: <602591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602591#issuecomment-7746885048
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215191849.EuFX0DzM5Ly3GQsXqyTedjpG8F9VLf88T6Yui90QGBc@z>

Had the same idea and was experimenting with that yesterday, but it looks like the app is completely non-functional without the server since the webkitgtk rewrite. I even tried patching out the hard dependency on node and `SERVER_PATH` at startup, but all this got me was a black screen, unfortunately. And I'm not sure it makes sense to expose a completely non-functional attr. But if you find a nice way around this that doesn't involve too much patching, please let me know, I'd be more than happy to take a look at it. You can find my unfinished work in https://github.com/thunze/nixpkgs/tree/stremio-linux-shell-split.
