From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Include xclip in the PATH for pass
Date: Fri, 06 Jun 2014 01:24:14 +0000
Message-ID: <2840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2840
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for pass(word-store) to send passwords to the
clipboard / X-selection, rather than echoing to the terminal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2840
base-commit: b8af23e4b756f50612695bd5db35eb5e54743ed7
