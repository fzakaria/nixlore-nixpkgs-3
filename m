From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 09:29:22 +0000
Message-ID: <86459.c622925699@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-622925699
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> users need to know that a) nerdfonts is the right package, b) there's fonts argument which needs to be (or can be) overridden and c) how is the name of the font written exactly in nerdfonts repository.

Officially that should go to Chapter 16: https://nixos.org/nixpkgs/manual/#chap-packages

But, I'd spare my self the pain of docbook since Nixpkgs / Nix is in the process of changing documentation format, see https://github.com/NixOS/rfcs/pull/64 .
