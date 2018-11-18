From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: mirrors: http -> https, https before http, http before ftp
Date: Sun, 18 Nov 2018 08:25:36 +0000
Message-ID: <50560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50560
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because HTTP has a higher probability of working behind proxies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50560
base-commit: 6fe39605df41884873e4df472d1269c363ec060c
