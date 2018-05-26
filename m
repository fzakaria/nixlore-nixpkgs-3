From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update policy of linux_latest in stable channels
Date: Sat, 26 May 2018 14:39:44 +0000
Message-ID: <41100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41100
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it allowed to update `linux_latest` to a newer major version of the kernel on a stable channel?

Currently `linux_latest` in 18.03 points to an un-maintained kernel (4.15). This gives of false sense of security to its users.
I suggest that either `linux_latest` be removed from stable channels or kept up-to-date (to the extent that is possible?).

cc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41100
