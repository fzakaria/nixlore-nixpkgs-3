From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: 2.4.47 -> 2.4.48
Date: Sun, 06 Jan 2019 15:28:08 +0000
Message-ID: <51962.c451750136@nixpkgs.nixlore.dev>
In-Reply-To: <51962@nixpkgs.nixlore.dev>
References: <51962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51962#issuecomment-451750136
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there's a few packages that still use `attr/xattr.h` which was [removed from attr in 2.4.48](http://git.savannah.nongnu.org/cgit/attr.git/commit/?id=7921157890d07858d092f4003ca4c6bae9fd2c38), eg. [`bcachefs-tools`](https://hydra.nixos.org/build/86754942).
