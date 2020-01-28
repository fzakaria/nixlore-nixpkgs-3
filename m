From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Tue, 28 Jan 2020 22:48:29 +0000
Message-ID: <77989.c579503847@nixpkgs.nixlore.dev>
In-Reply-To: <77989@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#issuecomment-579503847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer to wait for 20.03 branching before removing things to give a little bit more time for people still using these.

I'm for sure not the resident expert on these things in this particular PR, but when it comes to 20.03 it seems to shaping up like a lot of package removals.

Also noted that this PR could use some `throws` in `aliases.nix` to point that the packages have been removed (and to use newer versions).

I'm also with @Ma27 with what you think about glibc 2.30.
