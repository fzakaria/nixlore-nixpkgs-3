From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchsvn: handle redirect(s)
Date: Fri, 01 Nov 2013 21:56:53 +0000
Message-ID: <1159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of failing if the server redirects us to a new URL, accept up to
2 redirects by printing 2 extra p's to subversion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1159
base-commit: 576058fe0e6d2188a5f3ed9bc2506dd1a09f6ad4
