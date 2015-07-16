From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 16 Jul 2015 19:38:11 +0000
Message-ID: <8567.c122064128@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-122064128
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what's the use case for `leaveDotGit = true`? It seems one could clone the repository with a normal `git clone`, then `rm -rf` the .git folder, and viola, you have a deterministic fetch. What am I missing?
