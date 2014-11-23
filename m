From: "mirdhyn" <mirdhyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] updated Atom Editor to v0.150.0 and fixed apm LD_LIBRARY_PATH
Date: Sun, 23 Nov 2014 13:25:10 +0000
Message-ID: <5092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5092
X-GitHub-Login: mirdhyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installing/uninstalling atom editor modules without apm wrapped was causing `error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory` for some modules

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5092
base-commit: 48a1b59f6aa0c38c419dc128bc76f23adbcdca19
