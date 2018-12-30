From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add automatic generation of library function documentation
Date: Sun, 30 Dec 2018 00:20:02 +0000
Message-ID: <53055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53055
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Important**: Please also see #49275. Only one of these pull requests should be merged.

cc: @Infinisil @grahamc  

-------

Modifies the build process of the manual to invoke nixdoc
automatically to generate XML files with function documentation.

Currently documentation is present for five of the files in `lib/`.

To add another file to the generated docs, both
`doc/functions/library.xml` and `doc/lib-function-docs.nix` must be
updated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53055
base-commit: 45c073e4da8ef4234f07f537238b65a31788d99b
