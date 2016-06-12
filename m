From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.2.0 -> 1.5.0
Date: Sun, 12 Jun 2016 23:35:06 +0000
Message-ID: <16110.c225467072@nixpkgs.nixlore.dev>
In-Reply-To: <16110@nixpkgs.nixlore.dev>
References: <16110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16110#issuecomment-225467072
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also tested OK on OSX

```
Kraniums-MacBook-Pro:~ kranium$ uname -a
Darwin Kraniums-MacBook-Pro.local 14.5.0 Darwin Kernel Version 14.5.0: Tue Sep  1 21:23:09 PDT 2015; root:xnu-2782.50.1~1/RELEASE_X86_64 x86_64
Kraniums-MacBook-Pro:~ kranium$ nox-review pr 16110
=== Reviewing PR 16110 : augeas: 1.2.0 -> 1.5.0
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /var/folders/lk/w3m5lzw94wj0hhtf9kxn45n40000gn/T/nox-review-mmrs224a: augeas
/nix/store/xd47x015qbr2g09if9ib6107bhcx1dic-augeas-1.5.0
Result in /var/folders/lk/w3m5lzw94wj0hhtf9kxn45n40000gn/T/nox-review-mmrs224a
total 8
lrwxr-xr-x  1 kranium  staff  56 Jun 13 07:29 result -> /nix/store/xd47x015qbr2g09if9ib6107bhcx1dic-augeas-1.5.0
```
