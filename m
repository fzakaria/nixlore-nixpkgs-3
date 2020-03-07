From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sat, 07 Mar 2020 17:39:32 +0000
Message-ID: <80528.c596113404@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596113404
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Unless_, we'll decide we don't mind having both a `libluv` derivation built using `mkDerivation` (used only by `neovim`) and another, (completely) automatically generated `luv` derivation built using `buildLuarocksPackage` (which will be used by `nvim-client`). This is the current state of this PR.

Please forgive me @teto for insistingly stating this is good enough, considering upstream's complicated flaws no body seems to care besides us.
