From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcec: patch dlopen path
Date: Tue, 04 Nov 2014 03:03:47 +0000
Message-ID: <4821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4821
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we get:

```
libcec.so.2: cannot open shared object file: No such file or directory
Cannot load libcec.so
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4821
base-commit: 6a117fb0b8b9d602cee775b6bb6d250c73106d48
