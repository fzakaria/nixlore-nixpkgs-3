From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: Add centos mirror
Date: Tue, 13 Aug 2019 21:00:39 +0000
Message-ID: <66537.c521007296@nixpkgs.nixlore.dev>
In-Reply-To: <66537@nixpkgs.nixlore.dev>
References: <66537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66537#issuecomment-521007296
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured while we previously used both `centos-6/` and `centos-7/`, there is actually also a plain `mirror.centos.org/centos`, which holds both of them.
I think this is now a pretty clean solution, e.g. compare:

- https://archive.kernel.org/centos-vault/
- http://vault.centos.org
- http://mirror.centos.org/centos/
