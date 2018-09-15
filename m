From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Sat, 15 Sep 2018 20:40:55 +0000
Message-ID: <44372.c421631315@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-421631315
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huge 👍to this. How much I mind old versions for me is roughly proportional to how long the builds are (if they all take 5 seconds, I don't really care) and how much duplicated code there is between them (LLVM is an awful offender here). As someone who often needs changes to LLVM because of its integration with the Darwin stdenv, old versions of LLVM have been the bane of my existence.
