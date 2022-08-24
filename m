From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce some node packages technical debt
Date: Wed, 24 Aug 2022 20:32:22 +0000
Message-ID: <82662.c1226276732@nixpkgs.nixlore.dev>
In-Reply-To: <82662@nixpkgs.nixlore.dev>
References: <82662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82662#issuecomment-1226276732
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this topic, it would be nice if there was a way to run `generate.sh` for a single package. Right now I'm trying to add a package for the first time, and so far I've been waiting about an hour despite being on a fast fiber connection... it's rather offputting.

Also it looks like the script updates every single Node package, which doesn't seem great when I want to make a PR to add one new package, not update the world.
