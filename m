From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb broken on macOS
Date: Thu, 04 Oct 2018 19:57:28 +0000
Message-ID: <47886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47886
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description



### Steps to reproduce

Run ```nix-shell -p lldb --run lldb```, observe:
```
dyld: Library not loaded: /nix/store/s2akgyr60hfrd9xl28hazh37flx5kaz3-llvm-5.0.2-lib/lib/liblldb.5.0.2.dylib
  Referenced from: /nix/store/x786h56j2x0nzp95nx8jf55f2iai8jh0-lldb-5.0.2/bin/lldb
  Reason: image not found
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47886
