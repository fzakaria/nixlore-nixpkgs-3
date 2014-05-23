From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libGL error: Couldn't dlopen libudev.so.1 or libudev.so.0
Date: Fri, 23 May 2014 16:06:50 +0000
Message-ID: <2731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2731
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesa-10.1.3` try to dlopen libudev, cause some applications failed.

example:

```
  $ mkdir -pv /tmp/game
  $ renpy /tmp/game
```

output

```
libGL error: Couldn't dlopen libudev.so.1 or libudev.so.0, driver detection may be broken.
python: loader.c:129: asserted_dlsym: Assertion `result' failed.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2731
