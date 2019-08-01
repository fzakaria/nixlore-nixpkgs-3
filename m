From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Thu, 01 Aug 2019 14:37:50 +0000
Message-ID: <65728.c517315866@nixpkgs.nixlore.dev>
In-Reply-To: <65728@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#issuecomment-517315866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really an ADT though, https://github.com/shlevy/nix-adt/ would be more like it (and might be nice to reserve `adt` for <s>that</s> something like that). This is more like an untagged union, because you e.g. couldn't distinguish between `listOf str` and `listOf int` when the value is `[]`.
