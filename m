From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Fix cross compilation of LLVM-3.9
Date: Tue, 25 Apr 2017 20:01:19 +0000
Message-ID: <25218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25218
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Although LLVM now cross compiles successfully the executable do not run, the
`RUNPATH` of the resultant executables in incorrect, it does not contain the
LLVM lib output.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25218
base-commit: 1bcd56b6e659f22c89ac6ec0411c9dd30866f68f
