From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shairport-sync service: add module
Date: Fri, 27 Nov 2015 01:54:47 +0000
Message-ID: <11294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11294
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new service module for shairport-sync. Tested with a local and remote pulseaudio server. Needs to be run as a user in the pulse group to access pulseaudio.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11294
base-commit: ce9e17b7842919ce245bf9048e2e8324dac0331f
