From: "RumataEstor" <RumataEstor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargoSnapshot uses undefined 'have' command
Date: Fri, 17 Apr 2015 12:54:42 +0000
Message-ID: <7427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7427
X-GitHub-Login: RumataEstor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little after my recent upgrade of rust and accompanying tools i found an error to be emitted during user login process: 'have is not a command' or something similar. I found that command in the bash completion scripts in cargoSnapshot package.

I'd be glad to resolve the issue myself but won't be able to do so for the next 3 weeks. The issue is not critical, so it can wait if nobody is eager to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7427
