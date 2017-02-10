From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmllint is built without ICU
Date: Fri, 10 Feb 2017 11:36:21 +0000
Message-ID: <22623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22623
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
xmllint --version 2>&1 | grep ICU # should return an exit status of 0
```

16.09.git.89c567c (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22623
