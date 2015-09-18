From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Improve thunar/thunarx.
Date: Fri, 18 Sep 2015 07:17:06 +0000
Message-ID: <9908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9908
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows one to register plugins not built directly as
part of thunar by using an environment variable
instead of a build time fixed value.

This could allow one to wrap `thunar` in a `thunar-with-plugins`
package where plugins are declared instead of being found (a
bit in the same fashion as gstreamer plugins).

Note that when no environment variable present, simply
fallback to previous behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9908
base-commit: 222f5454a0432b70e8a1f3dfea0e69b70cf67590
