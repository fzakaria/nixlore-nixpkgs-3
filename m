From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add configuration for GitHub stale bot
Date: Fri, 15 Nov 2019 06:16:38 +0000
Message-ID: <73444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73444
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that RFC 0051 has been accepted, I'm working on implementing it.

The configuration added is taken from RFC 0051, and is the first step
toward implementing it. Next, we will have to enable the stale bot by
installing the GitHub application.

https://github.com/NixOS/rfcs/blob/master/rfcs/0051-mark-stale-issues.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73444
base-commit: dafbcb986ab850fb68f8edd6defca2b3c9b0857f
