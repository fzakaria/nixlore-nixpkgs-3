From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amarok: add necessary dependencies to fix failing build
Date: Mon, 28 Dec 2015 21:52:54 +0000
Message-ID: <12006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12006
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The amarok build has been failing for some time, this makes it build again.

Attention: Amarok will build with this, but the build in itself is still quite broken and music playback does not work because of other issues.
I will try to fix the remaining issues in follow-up pull requests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12006
base-commit: 97a40f6de67ea64d93c8a1b30daede3c22026f88
