From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Sun, 08 Sep 2019 15:47:57 +0000
Message-ID: <68244.c529215157@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-529215157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cancelled.  `staging-next` is showing ~1k regressions against "trunk" already, though much of that might be some random failures.  Perhaps it depends whether "we" specifically want this change in 19.09 (or more precisely, whether the release managers do).

EDIT: [apparently](https://discourse.nixos.org/t/nixos-19-09-feature-freeze/3707/13) they do want gcc8 in; we'll see how it goes.
