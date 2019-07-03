From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.19.1 -> 2.20.0
Date: Wed, 03 Jul 2019 00:33:10 +0000
Message-ID: <64206.r257211757@nixpkgs.nixlore.dev>
In-Reply-To: <64206@nixpkgs.nixlore.dev>
References: <64206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64206#pullrequestreview-257211757
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64206` passes
diff LGTM
binary works
```
[3 built, 120 copied (150.0 MiB), 26.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64206
1 package were build:
skrooge
```
```
./results/skrooge/bin/skrooge --help
##WARNING: Icon theme "breeze" not found.
##WARNING: Icon theme "breeze" not found.
##WARNING: Error: standard icon theme "breeze" not found!
##WARNING: Icon [skrooge] not found
Usage: ./results/skrooge/bin/skrooge [options] URL
Personal finances management made simple

Options:
  -v, --version              Displays version information.
  -h, --help                 Displays this help.
  -e, --env                  Display environment variables used by this
                             application.
  --author                   Show author information.
  --license                  Show license information.
  --desktopfile <file name>  The base file name of the desktop entry for this
                             application.

Arguments:
  URL                        Document to open
```
```
./results/skrooge/bin/skrooge # opens window
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
