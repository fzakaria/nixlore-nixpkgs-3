From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: physlock package enters infinite login loop
Date: Fri, 20 Oct 2017 11:49:01 +0000
Message-ID: <30605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was in that I've just added a package instead of using `services.physlock.enable` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30605
