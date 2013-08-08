From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: Add support for c-ares, asynchronous dns resolver
Date: Thu, 08 Aug 2013 17:46:04 +0000
Message-ID: <810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/810
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for c-ares resolver for curl, but does not enable it by default, because a lot of packages gets recompiled and i'm not sure if it's good to enable this by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/810
base-commit: 6ad9ad616094132de978cccd79fa9163f5f93ef5
