From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Every LXD container fails to start
Date: Sun, 29 Sep 2019 15:39:08 +0000
Message-ID: <69818.c536313774@nixpkgs.nixlore.dev>
In-Reply-To: <69818@nixpkgs.nixlore.dev>
References: <69818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69818#issuecomment-536313774
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Maybe updating `lxd` helps?
I started working on a PR, though I depend on a `haskellPackage` which fails to build.
https://github.com/wucke13/nixpkgs/tree/lxd
