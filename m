From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjsHEAD: unbreak
Date: Sat, 25 Feb 2017 15:42:23 +0000
Message-ID: <23133.c282491815@nixpkgs.nixlore.dev>
In-Reply-To: <23133@nixpkgs.nixlore.dev>
References: <23133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23133#issuecomment-282491815
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcjsHEAD would be cool, it’s less broken than ghcjs based on 7.x in my experience.

Though in practice it’s not too bad compiling the needed packages once; I create a fixed checkout with `git worktree` for my ghcjs project and use that (with fixes applied). The only way to not have your project break on every update. ;)
