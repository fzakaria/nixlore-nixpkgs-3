From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox fails to start
Date: Tue, 15 Dec 2015 04:13:58 +0000
Message-ID: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Couldn't start Dropbox.
This is usually because of a permissions error. Storing your home folder on a network share can also cause an error.

Get more help at https://www.dropbox.com/c/help/permissions_error

Please contact Dropbox support with the following info for help:

/tmp/dropbox_error9KrtSh.txt
```

The log file is https://gist.github.com/phunehehe/d9a053d156f5054aecc9

I suspect this has already been fixed in master, so I'm trying to reproduce, but downloading from https://dl.dropboxusercontent.com/u/17/dropbox-lnx.x86_64-3.12.4.tar.gz is taking a while. If it works, https://github.com/NixOS/nixpkgs/compare/release-15.09...phunehehe:dropbox-15.09 might be the right thing to do. I'll be back when I get more info.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11728
