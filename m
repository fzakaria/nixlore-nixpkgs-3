From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Sun, 12 Aug 2018 18:24:44 +0000
Message-ID: <44928.c412362126@nixpkgs.nixlore.dev>
In-Reply-To: <44928@nixpkgs.nixlore.dev>
References: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928#issuecomment-412362126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favor of these. I once had to spend a day reverting the previous attempt at such functions (https://github.com/NixOS/nixpkgs/commits/e3356b396d308264ab04cb3e997edc048af2fea2). The problem was that people starting exposing every configure flag as Nix function arguments...
