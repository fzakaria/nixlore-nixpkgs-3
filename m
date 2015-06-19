From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dont test i3
Date: Fri, 19 Jun 2015 08:47:46 +0000
Message-ID: <8399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8399
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i3 has sporadically failed to build for over a month due to something pointless with the test (https://github.com/NixOS/nixpkgs/issues/7957). I don't know the perl to fix it, but until someone does so, I think it's best to disable tests and allow it to continue to build. I've witnessed this causing some issues for newcomers.

This is the patch I've been using locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8399
base-commit: 7720c7d75fac24827c365a1565a1c950c6576984
