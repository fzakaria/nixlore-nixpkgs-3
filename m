From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: clean up
Date: Thu, 21 Nov 2019 00:05:11 +0000
Message-ID: <73841.r320566990@nixpkgs.nixlore.dev>
In-Reply-To: <73841@nixpkgs.nixlore.dev>
References: <73841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73841#pullrequestreview-320566990
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we add tests in `passthru` and use `pname` there? (not sure how I forgot this one)
Though these tests seem to timeout regularly
* https://hydra.nixos.org/build/107099448

Also, glib things are in `Requires`.
