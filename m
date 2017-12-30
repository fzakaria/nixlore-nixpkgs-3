From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: game dev tycoon doesn't work
Date: Sat, 30 Dec 2017 23:09:39 +0000
Message-ID: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Game Dev Tycoon fails to start. This is the error message:
```
./gamedevtycoon64-bin: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```

### Steps to reproduce

Install steam, start Game Dev Tycoon.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 17.09.git.cae4047 (Hummingbird)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33218
