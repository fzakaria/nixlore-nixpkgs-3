From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-interactive-rebase-tool: init
Date: Sun, 02 Feb 2020 07:40:26 +0000
Message-ID: <79078.c581107780@nixpkgs.nixlore.dev>
In-Reply-To: <79078@nixpkgs.nixlore.dev>
References: <79078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79078#issuecomment-581107780
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thanks. After running:

```
➜  nixpkgs git:(git-interactive-rebase-tool) nix-build --option sandbox true -A gitAndTools.git-interactive-rebase-tool ./. --check
```

I once again see that the tests pass.

I'll try to figure out how to get rid of those tests.
