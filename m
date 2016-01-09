From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: darktable: add version 2.0.0
Date: Sat, 09 Jan 2016 14:13:25 +0000
Message-ID: <11982.c170242406@nixpkgs.nixlore.dev>
In-Reply-To: <11982@nixpkgs.nixlore.dev>
References: <11982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11982#issuecomment-170242406
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something like this? [...]

Something like that.

> My approach would be to just have darktable-2 here. It will end up in the unstable channel, which is here for that. The 1.x version will continue to be present in nixos-15.09 for users who require a stable solution.

Sure. I also prefer a single (well-tested) version over bitrotting 'choices' that aren't (_cough_$otherdistro_cough_); just wanted to consider the possible alternatives so no-one can complain afterwards.
