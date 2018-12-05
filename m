From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.3 -> 1.6.0
Date: Wed, 05 Dec 2018 11:39:13 +0000
Message-ID: <51386.c444455983@nixpkgs.nixlore.dev>
In-Reply-To: <51386@nixpkgs.nixlore.dev>
References: <51386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51386#issuecomment-444455983
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 fails with 
```
runtime: failed to create new OS thread (have 6 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```
Same problem with the last PR: https://github.com/NixOS/nixpkgs/pull/50229
However, Hydra could build it: https://hydra.nixos.org/build/85306028
