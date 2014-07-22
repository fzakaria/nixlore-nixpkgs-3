From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lrzsz: Add package and add to picocom's path
Date: Tue, 22 Jul 2014 22:06:51 +0000
Message-ID: <3346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3346
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File transfer in picocom depends on the modem transfer binaries provided by lrzsz. This patch adds the lrzsz derivation and adds the binaries to the path of picocom.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3346
base-commit: 6ca53139228bf55798e00be2532d9c80d7315499
