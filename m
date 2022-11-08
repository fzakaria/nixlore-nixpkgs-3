From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't execute Meshroom
Date: Tue, 08 Nov 2022 00:10:41 +0000
Message-ID: <58389.c1306399980@nixpkgs.nixlore.dev>
In-Reply-To: <58389@nixpkgs.nixlore.dev>
References: <58389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58389#issuecomment-1306399980
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the binary Meshroom release running on NixOS, and there is an open [PR](https://github.com/edolstra/nix-warez/pull/9) to have this merged into the nix-warez repo.

Before that, I had tried to package Meshroom from source in nixpkgs, and got stuck on a bug in the `PySide2` package (#191313).
