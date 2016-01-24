From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Sun, 24 Jan 2016 22:55:04 +0000
Message-ID: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases the $sourceRoot is missing (eg: some ruby packages). Explain the error explicitly instead
of showing the following cryptic error:

```
find: cannot search `': No such file or directory
/nix/store/0p1afvl8jcpi6dvsq2n58i90w9c59vz1-set-source-date-epoch-to-latest.sh: line 12: [: : integer expression expected
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12602
base-commit: 95d892ec2666992b588cc7a9ee46b05cba300599
