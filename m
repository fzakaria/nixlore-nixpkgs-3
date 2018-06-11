From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tor: fix systemd service
Date: Mon, 11 Jun 2018 16:11:20 +0000
Message-ID: <41852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41852
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kindly contributed fix to what #39083 apparently broke when fixing what #37827 broke.

- [X] Tested by the original author.
- [X] Tested by me in NixOS VM with control socked and hidden services enabled. It works.

@dotlambda, can you verify it works with your config? Let's try really hard not to break anything this time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41852
base-commit: 4206554555f23df899eb9f8aea40661ad8947bee
