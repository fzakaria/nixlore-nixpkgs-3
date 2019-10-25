From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pydocumentdb: fix build
Date: Fri, 25 Oct 2019 02:55:09 +0000
Message-ID: <71962.c546179407@nixpkgs.nixlore.dev>
In-Reply-To: <71962@nixpkgs.nixlore.dev>
References: <71962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71962#issuecomment-546179407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

locally:
```
[19:44:10] jon@jon-desktop /home/jon/projects/nixpkgs (fix-pydoc)
$ nix build -f . pythonPackages.pydocumentdb python35Packages.pydocumentdb python36Packages.pydocumentdb python38Packages.pydocumentdb
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
[32 built, 52 copied (62.5 MiB), 41.3 MiB DL]
```
