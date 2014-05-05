From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rsyncd: default read/write permissions should be nobody:nogroup
Date: Mon, 05 May 2014 13:10:58 +0000
Message-ID: <2525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builtin group was "nobody", which we don't have.

Errors don't show up until a rsync daemon is run and clients try to write.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2525
base-commit: 90a7711e0867248a8a543e6ce892b51967861b75
