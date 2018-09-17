From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 17 Sep 2018 12:22:40 +0000
Message-ID: <45670.c421992792@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-421992792
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased with master and moved release notes from rl-18.09 to rl-19.03 just now.

@steveeJ thanks for the tip, I'll have a look at it. It would be cleaner (and possibly more secure) to go through the k8s api and lock down etcd access from outside the master host, I think.
