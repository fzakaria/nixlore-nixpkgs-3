From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.23.0 -> 1.24.0
Date: Tue, 21 Jun 2016 03:14:32 +0000
Message-ID: <16362.c227329776@nixpkgs.nixlore.dev>
In-Reply-To: <16362@nixpkgs.nixlore.dev>
References: <16362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16362#issuecomment-227329776
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed hash and made the patch osx-only

both build fine on linux and osx locally

```
[kranium@silverspark:~]$ uname -a
Linux silverspark 4.4.12 #1-NixOS SMP Wed Jun 1 19:16:06 UTC 2016 x86_64 GNU/Linux

[kranium@silverspark:~/git/github.com/womfoo/nixpkgs]$ nox-review pr 16362
=== Reviewing PR 16362 : aria2: 1.23.0 -> 1.24.0
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /tmp/nox-review-48jcr3a8: uget aria
/nix/store/pfbj5zfkns9di6v4b31gbsllf6sv6wx3-uget-2.0.8
/nix/store/iy4rm9avv1cvh2fc6b90fkv9hyvg9lsk-aria2-1.24.0
Result in /tmp/nox-review-48jcr3a8
total 0
lrwxrwxrwx 1 kranium users 54 Jun 21 09:56 result -> /nix/store/pfbj5zfkns9di6v4b31gbsllf6sv6wx3-uget-2.0.8
lrwxrwxrwx 1 kranium users 56 Jun 21 09:56 result-2 -> /nix/store/iy4rm9avv1cvh2fc6b90fkv9hyvg9lsk-aria2-1.24.0
```

```
Kraniums-MacBook-Pro:nixpkgs kranium$ uname -a
Darwin Kraniums-MacBook-Pro.local 14.5.0 Darwin Kernel Version 14.5.0: Tue Sep  1 21:23:09 PDT 2015; root:xnu-2782.50.1~1/RELEASE_X86_64 x86_64
Kraniums-MacBook-Pro:nixpkgs kranium$ nox-review pr 16362
=== Reviewing PR 16362 : aria2: 1.23.0 -> 1.24.0
==> Creating nixpkgs repo in /Users/kranium/.nox/nixpkgs
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /var/folders/lk/w3m5lzw94wj0hhtf9kxn45n40000gn/T/nox-review-3irqc935: aria
/nix/store/7gjvnzxmqw7nw76rh5sdsa8x903w1b0z-aria2-1.24.0
Result in /var/folders/lk/w3m5lzw94wj0hhtf9kxn45n40000gn/T/nox-review-3irqc935
total 8
lrwxr-xr-x  1 kranium  staff  56 Jun 21 10:46 result -> /nix/store/7gjvnzxmqw7nw76rh5sdsa8x903w1b0z-aria2-1.24.0
```
