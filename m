From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-2-init: directory contains user files. Symlinking may fail.
Date: Sat, 09 Mar 2019 01:59:01 +0000
Message-ID: <56932.c471135339@nixpkgs.nixlore.dev>
In-Reply-To: <56932@nixpkgs.nixlore.dev>
References: <56932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56932#issuecomment-471135339
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close for no more warning after update nix-channel (unstable)
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"19.09pre171786.34aa254f9eb"
```
