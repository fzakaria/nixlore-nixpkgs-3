From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Wed, 13 Mar 2019 13:21:35 +0000
Message-ID: <57123.c472418850@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472418850
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti

> haskellPackageOverrides

See the new patch. I made your ee1f34e9f1d89735d3ed78f8429d8435b807a247 not as violent with the HEAD of this branch. Does that look ok?

@danbst

> release notes

Done.

> lib/modules.nix: simplify pushDownProperties

Removed. Indeed that produced an overall negative effect of the metrics. I suspect nix needs tail call optimization to make that change useful.
