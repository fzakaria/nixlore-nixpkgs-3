From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.7.6 -> 1.8.0
Date: Tue, 30 Apr 2019 20:25:43 +0000
Message-ID: <60014.c488102043@nixpkgs.nixlore.dev>
In-Reply-To: <60014@nixpkgs.nixlore.dev>
References: <60014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60014#issuecomment-488102043
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support a backport as @etu does. It might be worth enabling the dump option by default given how frequently important updates occur. This might save some grief for anyone misguided enough to run gitea without proper backups (what was I thinking?!)...
