From: "foxmean" <foxmean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: ibus-libthai
Date: Tue, 17 Sep 2019 16:25:48 +0000
Message-ID: <68975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68975
X-GitHub-Login: foxmean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
IBus-LibThai is a Thai input method engine for IBus, based on the LibThai
library.

Currently, it provides 3 keyboard layouts internally:
  - Ketmanee
  - Pattachote
  - TIS-820.2538
(Thai XKB symbols are also supported.)

The input method also filters out invalid input sequences with 3 levels of
strictness:
  - Passthrough (no check)
  - Basic Check
  - Srict Check

For applications that support surrounding text retrieval/deletion,
it can also correct the invalid input sequences.

**Metadata**

* homepage URL: https://linux.thai.net/projects/ibus-libthai
* source URL: 
Git: https://github.com/tlwg/ibus-libthai
FTP: ftp://linux.thai.net/pub/thailinux/software/libthai
* license: GNU General Public License v2.0
* platforms: GNU/Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68975
