From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document PR "9.needs" labels
Date: Sat, 13 Feb 2016 14:59:17 +0000
Message-ID: <12946.c183683124@nixpkgs.nixlore.dev>
In-Reply-To: <12946@nixpkgs.nixlore.dev>
References: <12946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12946#issuecomment-183683124
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By changelog it's clearly meant the nixos release notes: <nixpkgs/nixos/doc/manual/release-notes/>. The other label seems rather generic.

So release notes for a PR on master should added to `nixos/doc/manual/release-notes/rl-unstable.xml`, right?

Please correct if wrong, in release notes the following should be added:
- new services
- breaking changes, aka renamed/removed services
- improvements: new services description

Also there is a  [doc/release-notes.xml](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes.xml) which last entry was in 2012 that better be removed if not used anymore.
