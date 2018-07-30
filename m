From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: use real paths of netboot files
Date: Mon, 30 Jul 2018 21:01:52 +0000
Message-ID: <44089.c409009165@nixpkgs.nixlore.dev>
In-Reply-To: <44089@nixpkgs.nixlore.dev>
References: <44089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44089#issuecomment-409009165
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any good reason to get rid of the `symlinkJoin` really. Thanks for hunting down the outside build products thing!
