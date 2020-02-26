From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] nixos/parsoid: fix service by reinstating nodePackages.parsoid
Date: Wed, 26 Feb 2020 19:16:57 +0000
Message-ID: <81022.c591594690@nixpkgs.nixlore.dev>
In-Reply-To: <81022@nixpkgs.nixlore.dev>
References: <81022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81022#issuecomment-591594690
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #80998 @Mic92 commented:

> However its a bit tricky because the node-package set needs to be regenerated for 20.03.

As I understand it this just involves running `node2nix`. Am I missing any hidden implications by doing this, or what's tricky about that?
