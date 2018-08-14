From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyld: Symbol not found: ___CFObjCIsCollectable
Date: Tue, 14 Aug 2018 21:31:39 +0000
Message-ID: <45042.c413023140@nixpkgs.nixlore.dev>
In-Reply-To: <45042@nixpkgs.nixlore.dev>
References: <45042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-413023140
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
› objdump /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation -macho -exports-trie | grep ___CFObjCIsCollectable
0x00594E50  ___CFObjCIsCollectable
```
🤔
