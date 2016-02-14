From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] love -> 0.10 added
Date: Sun, 14 Feb 2016 14:54:54 +0000
Message-ID: <12991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12991
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LÖVE has different versions with partially incompatible API's. This commit adds the latest stable upstream version. I don't know what the canonical way of dealing with this is, so I left the oldest version (0.8) intact as "default". 0.9 has been added before by someone else in a similar way..

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12991
base-commit: bc00989ca54f94bb9cef0ed731f11a3f35f80fe2
