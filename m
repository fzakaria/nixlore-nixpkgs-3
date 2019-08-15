From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Thu, 15 Aug 2019 11:55:47 +0000
Message-ID: <63553.c521616082@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#issuecomment-521616082
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkNotDef` got removed by https://github.com/NixOS/nixpkgs/commit/0e333688cea468a28516bf6935648c03ed62a7bb#diff-490491facef0aa6a6dbe8ffc5bd97097 , probably because the properties managed to be implemented without this attribute.

There is not justification specific to `mkNotDef`, only arguments about the efficiency of the module system.
