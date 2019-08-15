From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppImage: No such file or directory
Date: Thu, 15 Aug 2019 22:00:12 +0000
Message-ID: <66696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66696
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Same issue as https://github.com/NixOS/nixpkgs/issues/46900 and https://github.com/tycho01/nix-config/issues/35 for running [Tusk AppImage](https://github.com/klaussinani/tusk/releases). Not resolved by https://github.com/NixOS/nixpkgs/pull/45973

```
❯ appimage-run tusk-0.23.0-i386.AppImage
/nix/store/w7y7691aqa1yqdxaw88r7jwzfdl2z3rj-appimage-exec: line 35: cd: /home/tyler/.cache/appimage-run/f61a146a3243c4e887878c0ca899010892b56a7b6405038e2716453d449dc390//squashfs-root: No such file or directory
/nix/store/w7y7691aqa1yqdxaw88r7jwzfdl2z3rj-appimage-exec: line 43: /home/tyler/.cache/appimage-run/f61a146a3243c4e887878c0ca899010892b56a7b6405038e2716453d449dc390/AppRun: No such file or directory
```

@BenBals did you have any luck?

**Additional context**
Alternate approach is to package per https://github.com/NixOS/nixpkgs/issues/46382

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66696
