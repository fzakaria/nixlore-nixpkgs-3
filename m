From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Mon, 06 Aug 2018 18:36:51 +0000
Message-ID: <44136.c410808918@nixpkgs.nixlore.dev>
In-Reply-To: <44136@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#issuecomment-410808918
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, these functions should not be in `trivial.nix` since they are not, in fact, trivial. (For example, they call `lib.generators.toPretty` which is very non-trivial.)
