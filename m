From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add 2.2.2 and update alias
Date: Tue, 19 May 2015 22:39:12 +0000
Message-ID: <7905.c103687515@nixpkgs.nixlore.dev>
In-Reply-To: <7905@nixpkgs.nixlore.dev>
References: <7905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7905#issuecomment-103687515
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with:

```
/nix/store/2gfa55w4kvrjrwlvvyn7vr4r3hvlc1mk-rvm-patchsets-da2e5b4d81e18154befef1448e037b844cb5a326-src/patches/ruby/2.2.2/railsexpress/01-zero-broken-tests.patch: No such file or directory
```

Maybe `rvm-patchsets.nix` should be updated as well?
