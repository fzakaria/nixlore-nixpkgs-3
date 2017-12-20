From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: more helpful error message for Debian users
Date: Wed, 20 Dec 2017 01:37:26 +0000
Message-ID: <32876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32876
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150328735

It would be user-friendlier to check `/proc/sys/kernel/unprivileged_userns_clone` and if it's disabled, print a `sysctl` command that user should run in order to enable it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32876
