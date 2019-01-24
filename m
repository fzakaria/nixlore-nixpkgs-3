From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wget spider mode throws errors because "unlink" isn't available
Date: Thu, 24 Jan 2019 21:58:16 +0000
Message-ID: <54558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54558
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Per title:

```
$ wget --spider -r '...'
Removing www.snaver.net/wp-content/uploads/halo/images/DSC00639.jpg.tmp.
unlink: No such file or directory
Spider mode enabled. Check if remote file exists.
--2019-01-24 13:57:03--  https://www.snaver.net/wp-content/uploads/halo/images/DSC00640.jpg
```


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54558
