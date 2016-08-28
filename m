From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: wrap with atomicparsley
Date: Sun, 28 Aug 2016 20:48:28 +0000
Message-ID: <18066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18066
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise --embed-thumbnail will crash youtube-dl while running.
- [x] doesn’t crash anymore

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18066
base-commit: c004c6e14d00845f9ee15f0f992eb06325f1bdd8
