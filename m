From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: 0.0.8 -> 0.0.9
Date: Fri, 22 Mar 2019 17:01:26 +0000
Message-ID: <57528.c475699414@nixpkgs.nixlore.dev>
In-Reply-To: <57528@nixpkgs.nixlore.dev>
References: <57528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57528#issuecomment-475699414
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, this seems to be broken for me. I'm using it on an older unstable (just via `callPackage`) and it's erroring due to the lack of a `name` attribute. I copy/pasted it from the previous commit and it seems to work.

I've built of versions of `discord` on all the active branches that the change was backported to and I cannot reproduce this issue.

This could have been a problem with an older revision.
If you have any problems feel free to open an [issue](https://github.com/NixOS/nixpkgs/issues)
