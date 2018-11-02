From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 19:38:15 +0000
Message-ID: <49429.c435486716@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-435486716
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I reproduce the failures repored by @GrahamcOfBorg locally?

Neither
```bash
nix build -f $PATH_TO_LOCAL_nixpkgs_CLONE/ osmium-tool
```
nor
```bash
cd $PATH_TO_LOCAL_nixpkgs_CLONE/
nix run nixpkgs.nox -c nox-review wip --against origin/master
```
gave me these errors.
