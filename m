From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git on OS X has SSL errors
Date: Mon, 21 Jul 2014 10:31:21 +0000
Message-ID: <3332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3332
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using git from nixpkg on OS X I get the following error when git pulling on a repo with an HTTPS remote:

``` shell
 % git pull                                                                                                                                                                                                        
fatal: unable to access 'https://github.com/Homebrew/homebrew/': SSL certificate problem: unable to get local issuer certificate
```

If I use the git binary that ships with the developer tools, no such error occurs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3332
