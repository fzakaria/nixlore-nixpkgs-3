From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Fri, 18 Jan 2019 19:14:20 +0000
Message-ID: <54280.c455656511@nixpkgs.nixlore.dev>
In-Reply-To: <54280@nixpkgs.nixlore.dev>
References: <54280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280#issuecomment-455656511
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops that might be right. I think I have done this before but it doesn't really make sense in this context. The value should probably be 1048576.

At the same time, maybe we should just leave off the bs value altogether? It defaults to 512 which will be support slow but at least it works. More advanced users can specify their own value.
