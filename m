From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Tue, 15 Sep 2015 23:15:59 +0000
Message-ID: <9329.c140578283@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-140578283
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on some of the errors, e.g.

```
/System/Library/Frameworks/Foundation.framework/Headers/NSObject.h:54:4: error: expected a type
- (nullable id)awakeAfterUsingCoder:(NSCoder *)aDecoder NS_REPLACES_RECEIVER;
   ^
```

I suspect apple is shipping a newer version of `clang` with 10.11 than we are.
