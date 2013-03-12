From: "pcapriotti" <pcapriotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix bip build
Date: Tue, 12 Mar 2013 20:10:20 +0000
Message-ID: <376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376
X-GitHub-Login: pcapriotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for bip is failing with the following error:

```
lex.l:19:6: error: conflicting types for 'yyparse'
src/conf.h:201:5: note: previous declaration of 'yyparse' was here
```

This commit adds a patch that fixes it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376
base-commit: 8d1ff12cdcb2d714515517417b9f3a4d4bdb2171
