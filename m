From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhall: add a static top-level executable for dhall
Date: Mon, 04 Sep 2017 19:59:53 +0000
Message-ID: <28994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28994
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before

```
→ ldd $(type -p dhall) | wc -l
114
```

now

```
→ ldd $(type -p dhall) | wc -l
12
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28994
base-commit: f01f86c5ca1b78244af9a1385282c0e7c5f6d2ad
