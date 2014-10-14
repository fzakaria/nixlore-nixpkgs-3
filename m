From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: aspell doesn't work
Date: Tue, 14 Oct 2014 13:29:19 +0000
Message-ID: <4521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4521
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/strip: can't process non-object and non-archive file
```

after:

```
$ nix-env -i aspell-dict-en-7.1-0
```

or:

```
$ nix-env -i aspell-dict-fr-0.50-3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4521
