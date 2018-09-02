From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 20:00:21 +0000
Message-ID: <45670.c417955993@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-417955993
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I hadn't thought about before: Would it make sense to add some notes on how to convert an easyCerts cluster to a non-easyCerts-cluster? I'm thinking specifically of how to deal with migrating, in case we change the way bootstrapping is done in the future. We can probably postpone it till then as well, but I'm sure some users would be interested in knowing how to do it.
