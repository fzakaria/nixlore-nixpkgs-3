From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wkhtmltopdf build failed on darwin
Date: Mon, 21 Dec 2015 11:25:17 +0000
Message-ID: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have no idea why it builds mariadb and postgresql.

https://gist.github.com/davidak/c2e98780dfb09d0ae398

that mariadb build fails is another issue (https://github.com/NixOS/nixpkgs/issues/11863).

```
$ sw_vers -productVersion
10.9.5
$ uname -a
Darwin unibook.local 13.4.0 Darwin Kernel Version 13.4.0: Wed Mar 18 16:20:14 PDT 2015; root:xnu-2422.115.14~1/RELEASE_X86_64 x86_64
```

@jb55

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11861
