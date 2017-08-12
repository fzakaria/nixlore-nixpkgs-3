From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] munin-node: scripts need to be executable to build a wrapper
Date: Sat, 12 Aug 2017 20:25:34 +0000
Message-ID: <28208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28208
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Munin service can't build.

"Builder called die: Cannot wrap
/nix/store/XXX-munin-available-plugins/plugin.sh because it is not an executable file"

###### Things done
- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files : service is running locally with same pluging

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28208
base-commit: 1e2529498db2367ac886ab68c7388dfbecc67a3d
