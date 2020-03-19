From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 19 Mar 2020 11:41:22 +0000
Message-ID: <82743.c601133094@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-601133094
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Hm it does work with `builtins.tryEval` and a `deepSeq` on the `unstructuredType.merge ...`, but that's not very nice. I'd have to do some changes to how types throw errors to make it work without `tryEval`.
