From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kippo: fix startup
Date: Fri, 07 Aug 2015 05:02:55 +0000
Message-ID: <9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9153
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being in a tmpfs, the pid folder needs to be checked for.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9153
base-commit: bbe4307715129f5b0f83b36f6ebdf06246ef02da
