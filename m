From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: libgcc_s.so.1 must be installed for pthread_cancel to work
Date: Sat, 18 May 2013 12:10:26 +0000
Message-ID: <542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `wine winbox.exe` result in following error(s):

```
libgcc_s.so.1 must be installed for pthread_cancel to work
wine client error:14: write: Bad file descriptor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542
