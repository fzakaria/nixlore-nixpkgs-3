From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: subsitute /run/current-system/sw/bin for hard-coded /{,s}bin
Date: Tue, 30 Dec 2014 09:44:44 +0000
Message-ID: <5505.c68342572@nixpkgs.nixlore.dev>
In-Reply-To: <5505@nixpkgs.nixlore.dev>
References: <5505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5505#issuecomment-68342572
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that this fix breaks it for non-nixos use.

How about including a PATH somehow, or only replacing when part of nixos?
