From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package at tries to call non-existing mail command
Date: Tue, 13 Nov 2018 16:21:31 +0000
Message-ID: <50317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50317
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
atd[28327]: Exec failed for mail command: No such file or directory
```

It would be nice to get an assertion failure by default when no mail configuration has been done in a NixOS module. 

## Steps to reproduce
`echo ls | at now` 
`systemctl status atd.service`
## Technical details

Any version of NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50317
