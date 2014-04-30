From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Wed, 30 Apr 2014 19:57:20 +0000
Message-ID: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A "broken" package is one where either "meta.broken = true" or build
platform != meta.platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2455
base-commit: 05f78d60c1857672f9405d09d5561d4fcddc6403
