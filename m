From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hipchat: there is no bin/ directory
Date: Fri, 05 Dec 2014 21:58:24 +0000
Message-ID: <5237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5237
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to care about the shipped wrapper script at all because we are creating our own wrapper for the `hipchat.bin` executable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5237
base-commit: 8297e09d78d30714f77230fcce22dfa0aaa5aa2a
