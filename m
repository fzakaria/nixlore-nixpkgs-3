From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Wed, 14 Mar 2018 18:12:03 +0000
Message-ID: <36842.c373122420@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373122420
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Yes, that sounds sensible; only exporting the necessary parts from the `default.nix` attribute set would be the other half (i.e. use `let … in { oneortwofunctions }`).

Hm. Maybe move the current default.nix to composer.nix, and create default.nix that imports composer and exports only tests?
