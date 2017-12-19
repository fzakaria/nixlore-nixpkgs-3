From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] http-prompt: disable tests
Date: Tue, 19 Dec 2017 18:10:46 +0000
Message-ID: <32856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32856
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The http-prompt tests do something with files, which leads to
permission errors during test execution.

For now replace the check with a executable sanity check.  I don't think that the tests ever ran though, so no idea why now

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32856
base-commit: 65fb15aaf8b4de22b846bb6de5c5d34c110ece84
