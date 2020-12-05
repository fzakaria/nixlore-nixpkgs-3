From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] perl: build deterministically
Date: Sat, 05 Dec 2020 01:19:37 +0000
Message-ID: <45064.c739099738@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064#issuecomment-739099738
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running NixOS on my MacBook Pro 11,1:

```
$ git remote add -f stigtsp git\@github.com\:stigtsp/nixpkgs
$ git checkout ebfa2534e97fb3e8150deed2618f0a862aae8af6
$ nix-hash --type sha256 $(nix-build -A perldevel)
# -- snip --
f8fc41bb8faafc5e644caf71d3ef18ca1cc103c424c9b254e4364fd225d78280
```
