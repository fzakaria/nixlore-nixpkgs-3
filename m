From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add Bosun, scollector, OpenTSDB and HBase
Date: Thu, 20 Nov 2014 15:06:57 +0000
Message-ID: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bundled all of these services up in to one pull request, as ultimately I was interested in getting Bosun working. I've got this running locally, and I can confirm `scollector` works, pushes data into `bosun`, which is storing data in OpenTSDB via HBase. Phew. So all parts seem to work! Would like someone to have a look over this before I merge it though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5064
base-commit: db25ecfcfe9ccecd01c8455e7492dc00c23a9731
