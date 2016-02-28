From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Sun, 28 Feb 2016 16:48:27 +0000
Message-ID: <13552.c189900844@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-189900844
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Off-topic.) Hmm, it's a shame that the nix language doesn't have the composition operator. I've seen quite a lot situations where I would use it. Here it doesn't simplify much, `builtins.fromJSON . builtins.readFile`, but when the nesting is deep, things get ugly without a similar operator.
