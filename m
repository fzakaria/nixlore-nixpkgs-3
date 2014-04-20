From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texinfo-5.2 tests fail on Darwin due to a bad zdiff
Date: Sun, 20 Apr 2014 19:43:57 +0000
Message-ID: <2338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2338
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Texinfo tests end:

```
+ test -f /nix/store/7bn2m7i6j8fmkvg4wwhjzp22ix822gkp-perl-5.16.3/bin/zdiff
+ test -f /nix/store/7bn2m7i6j8fmkvg4wwhjzp22ix822gkp-perl-5.16.3/bin/zdiff.exe
+ for dir in '$PATH'
+ IFS='     
'
+ test -f /nix/store/y2lsw31p99nyxqzs2cb6hb97x7dp2pnq-xz-5.0.5/bin/zdiff
+ test -f /nix/store/y2lsw31p99nyxqzs2cb6hb97x7dp2pnq-xz-5.0.5/bin/zdiff.exe
+ for dir in '$PATH'
+ IFS='     
'
+ test -f /nix/store/7wlnid5151igk5ix10l1cb4z6fv733bi-gcc-native/bin/zdiff
+ test -f /nix/store/7wlnid5151igk5ix10l1cb4z6fv733bi-gcc-native/bin/zdiff.exe
+ for dir in '$PATH'
+ IFS='     
'
+ test -f /nix/store/y2lsw31p99nyxqzs2cb6hb97x7dp2pnq-xz-5.0.5/bin/zdiff
+ test -f /nix/store/y2lsw31p99nyxqzs2cb6hb97x7dp2pnq-xz-5.0.5/bin/zdiff.exe
+ for dir in '$PATH'
+ IFS='     
'
+ test -f /bin/zdiff
+ test -f /bin/zdiff.exe
+ for dir in '$PATH'
+ IFS='     
'
+ test -f /usr/bin/zdiff
+ test -x /usr/bin/zdiff
+ return 0
+ zdiff ../../install-info/tests/ii-0041-expected-dir-file.gz ii41-NS2pHAw4.gz
/usr/bin/zdiff: line 49: setvar: command not found
/usr/bin/zdiff: line 50: setvar: command not found
/usr/bin/zdiff: line 49: setvar: command not found
/usr/bin/zdiff: line 50: setvar: command not found
Binary files ../../install-info/tests/ii-0041-expected-dir-file.gz and ii41-NS2pHAw4.gz differ
+ retval=2
+ rm -f ii41-NS2pHAw4 ii41-NS2pHAw4.gz
+ exit 2

FAIL: ii-0050-test
==================
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2338
