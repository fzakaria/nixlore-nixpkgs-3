From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Do we need LLVM 3.3 through 3.7 in nixpkgs?
Date: Sun, 10 Jan 2016 22:20:25 +0000
Message-ID: <12310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12310
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally try to get rid of old versions of packages unless we have a strong reason to keep them around. But the versions of LLVM seem to only grow. It seems fairly safe to kill 3.3 through 3.5, and possibly even 3.6 unless something is fundamentally using an old version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12310
