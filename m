From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds Coq contribs
Date: Tue, 20 Jan 2015 16:43:24 +0000
Message-ID: <5242.c70686704@nixpkgs.nixlore.dev>
In-Reply-To: <5242@nixpkgs.nixlore.dev>
References: <5242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5242#issuecomment-70686704
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review.

Changing hashes: I filed a bug upstream but don’t expect much from it; I’m trying to use `fetchzip` since it’s just about timestamps, but it’s not completely satisfying yet (see #5851).

Broken packages: the file `all.nix` includes everything from [this webpage](http://www.lix.polytechnique.fr/coq/pylons/coq/pylons/contribs/list/v8.4). Some of the listed packages are actually broken, or I don’t know how to build them. You are right: it might be better not to include them in the first place.
