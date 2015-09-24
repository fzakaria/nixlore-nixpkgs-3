From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make llvmPackages_3_7 the default?
Date: Thu, 24 Sep 2015 20:24:55 +0000
Message-ID: <10046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10046
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on #9329 it seems that OSX 10.11 will need to use clang-3.7. Are there any objections (particularly from linux-land) to making `llvmPackages_3_7` the default? 

We could set the default for darwin only, but I'd rather not do that unless there's a good reason.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10046
