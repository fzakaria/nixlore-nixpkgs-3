From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add MediaTomb service
Date: Thu, 26 Mar 2015 17:02:47 +0000
Message-ID: <7006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7006
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the mediatomb package exists, it lacks a service definition. I based it off the mpd service file. I'm not 100% sure it is nixos idiomatic, but it does function correctly (at least on my test machines).

Raising pull request for comments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7006
base-commit: 230182f61b001ff04f418c2e8ef9561235f6e002
