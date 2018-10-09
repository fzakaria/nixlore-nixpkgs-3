From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: scuttlebot
Date: Tue, 09 Oct 2018 15:50:58 +0000
Message-ID: <44647.c428246595@nixpkgs.nixlore.dev>
In-Reply-To: <44647@nixpkgs.nixlore.dev>
References: <44647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44647#issuecomment-428246595
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty silly to leave both this and [my PR](https://github.com/NixOS/nixpkgs/pull/43661) open. Can someone close one of them? The recommended process for adding node packages (detailed [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md)) inevitably leads to a large merge conflict, since `node2nix` must be re-ran on the whole package set, which is presumably why my PR wasn't accepted. 

There's absolutely no reason why `scuttlebot` can't be packaged, so it would be nice to see some progress on this. It would also be nice to know how we're supposed to package node packages, since following the recommended procedure clearly leads to a rejected PR.
