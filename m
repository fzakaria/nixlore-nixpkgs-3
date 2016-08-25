From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pulseaudio: remove stray load-modules
Date: Thu, 25 Aug 2016 17:37:10 +0000
Message-ID: <17994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17994
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an additional load-modules put into `default.pa` which caused
pulse to fail.
- [x] pa starts again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17994
base-commit: d378f5fe111860df6104cc9cd7c4d9a60c7da30a
