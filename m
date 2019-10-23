From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.22.0-r1 -> 3.29.0-r1 + sqlite fix
Date: Wed, 23 Oct 2019 00:43:13 +0000
Message-ID: <71711.c545214083@nixpkgs.nixlore.dev>
In-Reply-To: <71711@nixpkgs.nixlore.dev>
References: <71711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71711#issuecomment-545214083
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should off merging this until sqlite 3.30 lands...

```
src/apsw.c:63:2: error: #error Your SQLite version is too old. It must be at least 3.29
 #error Your SQLite version is too old.  It must be at least 3.29
  ^~~~~
In file included from /nix/store/imarc2jsq4ms73njy64v3lw7cdlah849-python-2.7.16/include/python2.7/Python.h:8,
                 from src/apsw.c:74:
```
