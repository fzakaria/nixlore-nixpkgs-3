From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hack: invoke wrapper hook manually
Date: Fri, 03 Apr 2020 23:33:19 +0000
Message-ID: <84220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84220
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is less of a PR, more of an issue - why was `gappsWrapperArgsHook` not invoked automatically? this used to work a while back and stopped at some point..

noticed as the file open dialog has stopped working again.. ie crashes the program

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84220
base-commit: 7e076bf29111997c4a5a65e197c2c5dd15dd559b
