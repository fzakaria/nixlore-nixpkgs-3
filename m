From: "zopa" <zopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git has an undeclared runtime dependency on ssh
Date: Tue, 11 Mar 2014 20:41:17 +0000
Message-ID: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923
X-GitHub-Login: zopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `git clone` with my still-quite-new nix environment, I get:

```
error: cannot run ssh: No such file or directory
```

Installing openssh fixes the problem for me, of course. But this means that git really ought to declare a dependency on openssh, no?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1923
