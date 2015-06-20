From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uwsgi: Add user/group for uwsgi service.
Date: Sat, 20 Jun 2015 02:54:58 +0000
Message-ID: <8429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8429
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add a uwsgi directory under /run (defaulting to /run/uwsgi) where the uwsgi user can place sockets.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8429
base-commit: 97ae36691ef34f01e5f3fb2b7370be186af17b3f
