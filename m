From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 21 Aug 2020 13:21:00 +0000
Message-ID: <87828.c678287333@nixpkgs.nixlore.dev>
In-Reply-To: <87828@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#issuecomment-678287333
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything blocking this PR ? Would be nice to have `rethinkdb` back for the 20.09 ?

It's at `2.4.7` in staging

```
[06:20:45] jon@jon-desktop /home/jon/projects/nixpkgs (staging)
$ nix-build -A python3Packages.rethinkdb
these paths will be fetched (0.19 MiB download, 1.06 MiB unpacked):
  /nix/store/n4v4gpql8jyan744ag96vsmrdcvvrln5-python3.8-rethinkdb-2.4.7
copying path '/nix/store/n4v4gpql8jyan744ag96vsmrdcvvrln5-python3.8-rethinkdb-2.4.7' from 'https://cache.nixos.org'...
/nix/store/n4v4gpql8jyan744ag96vsmrdcvvrln5-python3.8-rethinkdb-2.4.7
```
