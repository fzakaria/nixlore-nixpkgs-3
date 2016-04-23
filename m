From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle-2.12 not functioning
Date: Sat, 23 Apr 2016 16:13:17 +0000
Message-ID: <14931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14931
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't run gradle-2.12 on NixOS 16.09pre79453.32b7b00. Here is the error I get:

```
FAILURE: Build failed with an exception.

* What went wrong:
Failed to load native library 'libnative-platform.so' for Linux amd64.

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log ou
```

Tried both with and wihtout nix-shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14931
