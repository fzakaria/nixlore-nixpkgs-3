From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Thu, 06 Sep 2018 21:05:36 +0000
Message-ID: <45670.c419241123@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-419241123
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens it turns out to be complicated to have cfssl out-of-the-box deal with multiple CA-certs, so here's another way of handling the issue of access to etcd vs. kubernetes: https://github.com/johanot/nixpkgs/commit/7614c56dbddbe48921b22cce8020df079db1ca68 - with etcd rbac enabled. Let me here what you think.
