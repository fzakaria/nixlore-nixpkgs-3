From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Sun, 25 Aug 2019 20:21:21 +0000
Message-ID: <67461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would normally not merge a major version bump from Mailman 2.x to 3.x to a stable release branch, but I am pretty sure that nobody has been using this package. It was never in a usable shape without major glue code and/or a NixOS module. I'd like to remedy those issue now and I'd rather start that effort based on a current version of Mailman.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67461
base-commit: 3c83ad6ac13b67101cc3e2e07781963a010c1624
