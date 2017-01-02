From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webkitgtk: make 2.14 the default
Date: Mon, 02 Jan 2017 12:40:35 +0000
Message-ID: <21583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21583
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been running 2.14 as a default for some time now, no apparent problems (none expected either, since the API should be stable)

Not sure if this needs to go to staging ...

###### Things done

There is also a security update for 2.14, if we decide not to update the default version, I'll create a new PR for that.

- Built on platform(s)
   - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21583
base-commit: 202e83585200d2e48a98b8183c178523cb9bf33b
