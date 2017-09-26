From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchFromGitHub: Always add meta.homepage to the derivation
Date: Tue, 26 Sep 2017 19:04:36 +0000
Message-ID: <29815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The attribute meta.homepage was only added if "fetchFromGitHub = false"
which might be unexpected. Now, it will be set unconditionally.

Not sure if this is a good idea / worth it. Consider it an suggestion (could make it more foolproof https://github.com/NixOS/nixpkgs/commit/a33402b89009094d7c7b43d9f3c542120a8b55d2 :smile:).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29815
base-commit: 65dd7539120ad1c6a661c479cef7916352b8c500
