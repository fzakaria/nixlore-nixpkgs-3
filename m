From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Pump.io
Date: Fri, 04 Dec 2015 10:32:46 +0000
Message-ID: <11451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11451
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pump.io is a social server with an ActivityStreams API (http://pump.io). It's a nodejs web application.

I am running this (rebased on nixos-unstable) on my server with mongodb (redis also worked). It runs inside a container behind nginx reverse proxy. There is also a simple test case for the service.

I'm not sure if I have put the package and module in the correct directory, so please advise what is best.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11451
base-commit: b89514eced6d32203982c54e0ad8c2f83dbca900
