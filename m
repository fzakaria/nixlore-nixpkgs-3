From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.5 -> 1.6.6
Date: Sun, 25 Mar 2018 13:29:23 +0000
Message-ID: <36596.c375970615@nixpkgs.nixlore.dev>
In-Reply-To: <36596@nixpkgs.nixlore.dev>
References: <36596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36596#issuecomment-375970615
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bots are taking our jobs! #37146 

But the module update would still be needed. In addition I found out that parallel building can be enabled for znc (["if you are on a dedicated server and your CPU has more than one core, you can use make -jX where X is the number of CPU cores to speed up compilation"](https://wiki.znc.in/Installation#Source_Tarball)). Those things could be done in a single PR.
