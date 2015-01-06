From: "brendanlong" <brendanlong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: Update to 1.4
Date: Tue, 06 Jan 2015 07:23:57 +0000
Message-ID: <5598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5598
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new go_1_4 package, and changes the "go" package to point to it.

Big changes:
- [Go is on GitHub now](https://groups.google.com/forum/#!topic/golang-dev/sckirqOWepg).
- Go Tools moved to golang.org/x/tools
- Had to change the ca-cert patch again to make it apply.
- [Editor config files aren't included in the core Go repo anymore](https://groups.google.com/forum/#!topic/golang-dev/SA7fD470FxU). If you want to continue providing the Emacs config file, we can get it from [go-mode](https://github.com/dominikh/go-mode.el).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5598
base-commit: 50469c151179a6fa6d198e03cddd27035d036267
