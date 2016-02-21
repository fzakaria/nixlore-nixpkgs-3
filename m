From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 14:54:34 +0000
Message-ID: <13134.c186834812@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186834812
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong Thanks for the investigative work. #4621 does look relevant, although I haven't set `ignoreCollisions` anywhere (and I think it defaults to `false`). Where should I place the workaround you suggested? It looks like a package derivation. Also, we should still look to fix this appropriately, for everyone, right?

@vcunat Sorry, but it doesn't. I've tried that and explicitly said as much in my original post.
