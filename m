From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add coreutils dependency to ant launcher script
Date: Tue, 16 Sep 2014 02:26:24 +0000
Message-ID: <4106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4106
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps with #4105 but doesn't fully fix it. Changes the error from a broken readlink to 

```
$ result/bin/ant 
Unable to locate an executable at "/System/Library/Frameworks/JavaVM.framework/Versions/A/bin/java" (-1)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4106
base-commit: 87eb8fcf834b8b7fb0dd6871e2e912c98052ee7d
