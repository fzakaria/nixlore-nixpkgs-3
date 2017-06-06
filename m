From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] generators.toPretty and traceValSeqN
Date: Tue, 06 Jun 2017 21:07:03 +0000
Message-ID: <26433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26433
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First introduces a pretty printing generator, then uses that to create a debugging function that only goes `n` levels deep. See commit messages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26433
base-commit: d7a5f07650daf9fcd5a55422c7458ab07eace686
