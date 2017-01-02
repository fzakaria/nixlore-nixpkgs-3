From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.1.0 -> 3.2.0 (with caveats)
Date: Mon, 02 Jan 2017 15:22:17 +0000
Message-ID: <21552.c269985599@nixpkgs.nixlore.dev>
In-Reply-To: <21552@nixpkgs.nixlore.dev>
References: <21552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21552#issuecomment-269985599
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've managed to bring back `dnn` through `-DBUILD_PROTOBUF=OFF`, `xfeatures2d` looks like it will be trickier to fix so it's still disabled, which is a pity because I imagine it has 100x more users than `dnn`.
