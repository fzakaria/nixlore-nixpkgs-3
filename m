From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: Fix webkitgtk for macOS
Date: Tue, 02 Jan 2018 15:01:47 +0000
Message-ID: <33307.r86157705@nixpkgs.nixlore.dev>
In-Reply-To: <33307@nixpkgs.nixlore.dev>
References: <33307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33307#pullrequestreview-86157705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
#if !__BIG_ENDIAN__ && !__LITTLE_ENDIAN__
     ^
/nix/store/ib67r0hzmdfyv0q68y3z632xpd2pd9a5-CF-osx-10.10.5-private/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:39:5: warning: '__BIG_ENDIAN__' is not defined, evaluates to 0 [-Wundef]
#if __BIG_ENDIAN__ && __LITTLE_ENDIAN__
    ^
/nix/store/ib67r0hzmdfyv0q68y3z632xpd2pd9a5-CF-osx-10.10.5-private/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:363:5: warning: '__LLP64__' is not defined, evaluates to 0 [-Wundef]
#if __LLP64__
    ^
building of ‘/nix/store/m7abfcmrbnn7b3b709ghsk4nlh5hjk6b-webkitgtk-2.18.4.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/m7abfcmrbnn7b3b709ghsk4nlh5hjk6b-webkitgtk-2.18.4.drv’ failed
```
