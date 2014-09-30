From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Isabelle 2014 does not build on Linux
Date: Tue, 30 Sep 2014 21:46:30 +0000
Message-ID: <4338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4338
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following from the Isabelle build script on Linux, although it works fine on Darwin:

```
configuring
no configure script, doing nothing
building
### Cannot execute Poly/ML in 32bit mode (missing shared libraries for C/C++)
### Using bulky 64bit version of Poly/ML instead
/tmp/nix-build-isabelle-2014.drv-0/Isabelle2014/lib/Tools/java: line 6: /tmp/nix-build-isabelle-2014.drv-0/Isabelle2014/contrib/jdk/x86_64-linux/bin/java: No such file or directory
0:00:00 elapsed time, 0:00:00 cpu time
builder for `/nix/store/ib72wxfq02kj9zyvar4h1xfigxymm8id-isabelle-2014.drv' failed with exit code 127
error: build of `/nix/store/ib72wxfq02kj9zyvar4h1xfigxymm8id-isabelle-2014.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4338
