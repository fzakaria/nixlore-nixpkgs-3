From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add cachix as a blocker for channel updates
Date: Wed, 08 Jan 2020 12:20:21 +0000
Message-ID: <77311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77311
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cachix broke quite a few times in last year and it's really hard to keep up with that. Getting lots of support request (for example see https://discourse.nixos.org/t/cant-build-cachix-0-3-4/5390).

I hope this makes sense since it's a widely used service within community. I'm happy to be pinged when it does break, but I'd like for that to happen before users see the breakage, which is what release critical jobs are for.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77311
base-commit: 77a6737b7a4bcebec4ec505d982424528da30028
