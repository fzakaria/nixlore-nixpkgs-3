From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Wed, 24 Jul 2019 20:55:51 +0000
Message-ID: <63799.c514796682@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-514796682
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, pg 9.4 doesn't pass test. 9.5, 9.6, 10 and 11 work.

If it is complicated to fix test for pg9.4, then maybe we should skip it.
