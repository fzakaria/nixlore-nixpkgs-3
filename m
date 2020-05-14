From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 22:55:46 +0000
Message-ID: <86376.c628927521@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-628927521
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, as a tiny nitpick, this PR removed the (Unix-conventional) trailing newline from various files.

We have an [`.editorconfig`](https://github.com/NixOS/nixpkgs/blob/master/.editorconfig), what do we think about enforcing it in PRs via CI?
