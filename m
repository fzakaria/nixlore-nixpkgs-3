From: "miah" <miah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go 1.5 on OSX fails to build unable to locate sysctl
Date: Tue, 25 Aug 2015 07:47:34 +0000
Message-ID: <9437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9437
X-GitHub-Login: miah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
go tool dist: FAILED: sysctl machdep.cpu.extfeatures: exec: "sysctl": executable file not found in $PATH
builder for ‘/nix/store/jqgqfv3i61c5pi2f2vxar41k80fajmad-go-1.5.drv’ failed with exit code 1
error: build of ‘/nix/store/jqgqfv3i61c5pi2f2vxar41k80fajmad-go-1.5.drv’ failed
```

Log: https://gist.github.com/miah/67765a0452c09921c1b7

sysctl is of course included with osx, and located in /usr/sbin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9437
