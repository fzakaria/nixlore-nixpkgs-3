From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 2.11 -> 2.12
Date: Sat, 23 Apr 2016 15:49:02 +0000
Message-ID: <13970.c213767777@nixpkgs.nixlore.dev>
In-Reply-To: <13970@nixpkgs.nixlore.dev>
References: <13970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13970#issuecomment-213767777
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
