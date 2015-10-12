From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] oprofile: depend on kernel headers to correctly compile 'operf' util.
Date: Mon, 12 Oct 2015 10:19:59 +0000
Message-ID: <10346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 'operf' utility to be built linux kernel headers dependency should be added.
This is my first commit here, so please help me to be correct.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10346
base-commit: 0c248d1cb154aab1f1d65aacf208e6b0346a8ec5
