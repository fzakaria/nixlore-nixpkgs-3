From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Wed, 10 Jan 2018 08:06:16 +0000
Message-ID: <33589.c356529013@nixpkgs.nixlore.dev>
In-Reply-To: <33589@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#issuecomment-356529013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disabled fixed output derivations with run-time dependencies across the board.

This confuses me.  I don't think nix allows fixed-output derivations to retain any rutime references.  EDIT: ah, eval-time check for `buildInputs`, right...
