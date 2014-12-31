From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: subsitute /run/current-system/sw/bin for hard-coded /{,s}bin
Date: Wed, 31 Dec 2014 12:51:43 +0000
Message-ID: <5505.c68440104@nixpkgs.nixlore.dev>
In-Reply-To: <5505@nixpkgs.nixlore.dev>
References: <5505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5505#issuecomment-68440104
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx well... It would be nice to make the patch optional but default, with a `useNixosPaths?true` parameter...
