From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2017-09-29T19-16-56Z -> 2018-01-02T23-07-00Z
Date: Thu, 11 Jan 2018 12:30:44 +0000
Message-ID: <33724.r88150718@nixpkgs.nixlore.dev>
In-Reply-To: <33724@nixpkgs.nixlore.dev>
References: <33724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33724#pullrequestreview-88150718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/yr9jqvwbpndlkclkzl22x87rhw6sq8gf-go-1.9.2/share/go/bin/.go-wrapped
  Reason: no suitable image found.  Did find:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/yr9jqvwbpndlkclkzl22x87rhw6sq8gf-go-1.9.2/share/go/bin/.go-wrapped
  Reason: no suitable image found.  Did find:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
builder for '/nix/store/h7s6nmbqjw0yj28mjfymrkz2h15jk3js-minio-2018-01-02T23-07-00Z.drv' failed with exit code 32
error: build of '/nix/store/h7s6nmbqjw0yj28mjfymrkz2h15jk3js-minio-2018-01-02T23-07-00Z.drv' failed
```
