From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 03 Jan 2018 19:49:40 +0000
Message-ID: <31410.c355108805@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-355108805
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all,

I just added a two-node setup for tests. In the process of this I added the options `listenAddress`, `listenInterface`, `rpcAddress` and `rpcInterface`.

The tests run successfully here. Is there any further missing bit I oversee which would block this module from being merged?
