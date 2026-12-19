From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.28.0 -> 1.29.0
Date: Sat, 19 Dec 2026 15:46:21 +0000
Message-ID: <604628.c7869933476@nixpkgs.nixlore.dev>
In-Reply-To: <604628@nixpkgs.nixlore.dev>
References: <604628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604628#issuecomment-7869933476
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604628`
Commit: `18c359ca6ec921406b7a31cf15a8d77d1dcb0b0d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- foot

---

foot
<pre>checking for references to /build/ in /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0...
gzipping man pages under /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/share/man/
moving /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/lib/systemd/user/* to /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/share/systemd/user
patching script interpreter paths in /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0
stripping (with command strip and flags -S -p) in /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/lib /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2cgk5yavkgiw3dby9pr3701ja14cjj9h-foot-1.29.0-terminfo
checking for references to /build/ in /nix/store/2cgk5yavkgiw3dby9pr3701ja14cjj9h-foot-1.29.0-terminfo...
patching script interpreter paths in /nix/store/2cgk5yavkgiw3dby9pr3701ja14cjj9h-foot-1.29.0-terminfo
shrinking RPATHs of ELF executables and libraries in /nix/store/amfscaifljwprd0rcv03598dp8b28y0z-foot-1.29.0-themes
checking for references to /build/ in /nix/store/amfscaifljwprd0rcv03598dp8b28y0z-foot-1.29.0-themes...
patching script interpreter paths in /nix/store/amfscaifljwprd0rcv03598dp8b28y0z-foot-1.29.0-themes
shrinking RPATHs of ELF executables and libraries in /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug
checking for references to /build/ in /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug...
patching script interpreter paths in /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug
stripping (with command strip and flags -S -p) in /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug/lib
making symlink relative: /nix/store/k2yvvylnqyhzxdd9wj16dfk5q8p4ny8w-foot-1.29.0/lib/systemd/user
making symlink relative: /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug/lib/debug/foot
making symlink relative: /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug/lib/debug/.build-id/9f/e395323f333cdd05a4208b9312995e691dad3a.sourceoverlay
making symlink relative: /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug/lib/debug/.build-id/24/fab50843de4f5cefdfaeaff967bca9ef01af0f.sourceoverlay
making symlink relative: /nix/store/h6pwdihymlswhbv416j3dpg5gy76g5dh-foot-1.29.0-debug/lib/debug/footclient</pre>
