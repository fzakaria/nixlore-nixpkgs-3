From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Declarative nginx module with ACME support
Date: Tue, 31 May 2016 13:51:31 +0000
Message-ID: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make the nginx config declaritive and therefore to easily generate locations/vhosts e.g. for many domains on a reverse proxy.
###### Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Tested excessively on multiple production machines since around february.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15862
base-commit: 356c2fe00dcadfb61f01d3962bb61f0210dfb957
