From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.1.11 -> 2.3.1
Date: Mon, 24 Feb 2020 09:48:25 +0000
Message-ID: <80777.r363264121@nixpkgs.nixlore.dev>
In-Reply-To: <80777@nixpkgs.nixlore.dev>
References: <80777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80777#pullrequestreview-363264121
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and confirmed working on NixOS. For macOS it says

```
builder for '/nix/store/jlr979znfyxyiwrfrbijbs6w4kbrqwl1-dua-2.3.1.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/27kbk099g60x55p80bz0r52gcg60z5p0-source
  source root is source
  unpacking source archive /nix/store/wxzi4fxpwnkvcnjvy38vxhp92rdcky1v-dua-2.3.1-vendor.tar.gz
  dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
    Referenced from: /nix/store/01fyi95rmqzc3r1pfjaqfj0xaw3r9c2c-gettext-0.20.1/lib/libintl.8.dylib
    Reason: no suitable image found.  Did find:
         /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
  /nix/store/wzarnmaz33i8qx9n858whzdkp6wfw9pr-stdenv-darwin/setup: line 840: 15020 Abort trap: 6           tar xf "$fn"
```

but that might be a problem on my machine.
