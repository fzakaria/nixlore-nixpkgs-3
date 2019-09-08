From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Sun, 08 Sep 2019 10:41:31 +0000
Message-ID: <68296.r285208375@nixpkgs.nixlore.dev>
In-Reply-To: <68296@nixpkgs.nixlore.dev>
References: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296#pullrequestreview-285208375
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a first glance it looks okay. Could you add a testcase to the `buildRustCrateTests` attribute?

The tests currently pass and are even cached meaning you are really not causing any changes to "old" expressions :+1:.
