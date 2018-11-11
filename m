From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.2 -> 1.5.3
Date: Sun, 11 Nov 2018 13:13:08 +0000
Message-ID: <50229.c437669218@nixpkgs.nixlore.dev>
In-Reply-To: <50229@nixpkgs.nixlore.dev>
References: <50229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50229#issuecomment-437669218
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm the previous comment, the builds on hydra seems to have been running for 0 seconds...

But from the failed build log above:
```
# code.gitea.io/gitea/vendor/gopkg.in/editorconfig/editorconfig-core-go.v1
runtime: failed to create new OS thread (have 2 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```

Maybe that's only an issue while building with the bot?
