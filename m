From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Fri, 21 Jul 2023 12:30:27 +0000
Message-ID: <66762.c1645506804@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-1645506804
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not including ssl is too restrictive as a lot of applications need internet access nowadays, has there been any talk about adding it back?

~The original intent was to keep the derivation as small as possible, mainly for in sandboxing use cases.
How much does it increase the closure size?
If the impact isn't too big I think it's OK.~

Scratch that, see https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-1645506746.
