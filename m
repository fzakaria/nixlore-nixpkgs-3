From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Kythe
Date: Sun, 23 Jul 2017 16:57:10 +0000
Message-ID: <27590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27590
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package kythe (http://www.kythe.io/) this weekend but ultimately it became too difficult for me to complete. 

I am making this ticket to attach how far I got such that if anyone else needs this package then they can try to continue from where I got to.

https://gist.github.com/anonymous/c2eedb1b7a0da4d139b248b9bb175755

The error was 

```
ERROR: Process exited with status 126.
```

at an early stage of running bazel build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27590
