From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] services.logstash: default options, examples and address update
Date: Tue, 20 Dec 2016 17:38:07 +0000
Message-ID: <21311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21311
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

services.logstash contains obsolete defaults,examples and uses `address` instead of `listenAddress`. Cleaning up these defaults will result in a logstash service which works out of the box and the documentation will show a sane example config

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21311
base-commit: b8b783221978bf8cbe1471bc9dae9fdf7ea4dce1
