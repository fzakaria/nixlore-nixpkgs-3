From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callPackage_i686 is counter-intuitive with parameter overrides
Date: Sat, 08 Aug 2015 18:51:17 +0000
Message-ID: <9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9170
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When one uses

```
foopkg = callPackage_i686 ../foopkg {
  barpkg = barpkg_baz;
}
```

the barpkg is a 64-bit version. Currently I don't see how to improve it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9170
