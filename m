From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Sun, 17 Mar 2019 02:22:42 +0000
Message-ID: <57247.c473609801@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-473609801
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note to self:

```
export NIXPKGS=`pwd`
nix-build $NIXPKGS -A monero-gui --run-env
monerod
```
