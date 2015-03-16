From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Mon, 16 Mar 2015 18:07:33 +0000
Message-ID: <6786.c81847819@nixpkgs.nixlore.dev>
In-Reply-To: <6786@nixpkgs.nixlore.dev>
References: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786#issuecomment-81847819
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Very strange indeed! From my connection in Washington, DC, this is what I see when I visit https://downloads.haskell.org/~ghc/7.10.1-rc3/:

```
Index of /~ghc/7.10.1-rc3/

../
```

If I use a German proxy, this is what I see:

```
Index of /~ghc/7.10.1-rc3/

../
ghc-7.10.0.20150316-src.tar.bz2                    16-Mar-2015 17:24            12101037
ghc-7.10.0.20150316-src.tar.xz                     16-Mar-2015 17:24            10545628
ghc-7.10.0.20150316-testsuite.tar.bz2              16-Mar-2015 17:24            11925372
ghc-7.10.0.20150316-testsuite.tar.xz               16-Mar-2015 17:24             7029588
ghc-7.10.0.20150316-windows-extra-src.tar.bz2      16-Mar-2015 17:26           100768461
ghc-7.10.0.20150316-windows-extra-src.tar.xz       16-Mar-2015 17:27           100248860
```

Is this, perhaps, a CDN issue? Who should I contact to sort this out?

/cc @thoughtpolice
