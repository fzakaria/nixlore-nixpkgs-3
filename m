From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: patch hardcoded "/bin/cat" in systemd-cat
Date: Wed, 24 Apr 2013 21:51:36 +0000
Message-ID: <488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, systemd-cat doesn't work here:

$ echo "hello world" | systemd-cat
Failed to execute process: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488
base-commit: b4687c696616a451af0557f3b31bf3fa2ed73ba9
