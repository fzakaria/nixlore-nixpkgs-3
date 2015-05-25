From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glfw: Update to 3.1.1 and build shared library.
Date: Mon, 25 May 2015 03:00:19 +0000
Message-ID: <7982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcWeber,
There is an issue that it doesn't install the cmake files into correct location(https://github.com/glfw/glfw/issues/483).
But AFAIKS, in nixpkgs, no one use glfw3 with cmake now, so it should be safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7982
base-commit: d8dab38fda0e48b31edc6fdd88ebfb1ad08c5105
