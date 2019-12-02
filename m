From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Status of Zen-kernel
Date: Mon, 02 Dec 2019 15:10:06 +0000
Message-ID: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In this [reddit topic](https://www.reddit.com/r/NixOS/comments/e4m2ds/newbie_zenkernel/) came the question up, why the Zen-kernel was removed from NixOS.

It was added in 2009 by @7c6f434c, but now it's not there anymore. I don't see when it was removed in the history.

https://github.com/NixOS/nixpkgs/commit/491255bbb35e8a80f09c291a4fd90464ac062efd
https://github.com/NixOS/nixpkgs/commit/03a91371146c7c1b1c684bf7b574cbfdd1b41928

The project is actively developed (latest commit 3 days ago) and having a kernel optimised for desktop use seems a nice idea.

https://github.com/zen-kernel/zen-kernel

Project desription is currently found here: https://liquorix.net/

>a distro kernel replacement built using the best configuration and kernel sources for desktop, multimedia, and gaming workloads.

Since packaging an additional kernel is actually quiet easy in NixOS, i might try it, but i will not be able to update it frequently. So an additional maintainer would be good.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74834
