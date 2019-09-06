From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 09:22:15 +0000
Message-ID: <68193.c528781443@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#issuecomment-528781443
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(To make review easier: I'm not sure what the normal way to build packages inside nixos is, but I found that I could build this with this invocation:
```
nix-build -E '((import <nixpkgs> {}).nixos {}).nixos-option' -I nixpkgs="$HOME/devel/nixpkgs"
```
)
