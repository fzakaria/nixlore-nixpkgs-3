From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exfat-nofuse: init at 2017-01-03
Date: Fri, 03 Feb 2017 18:54:17 +0000
Message-ID: <22412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22412
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Include the exfat kernel module because i had issues with certain file systems ("ERROR: unsupported FAT count: 2.").
The native kernel module does not have this issue.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested modprobe modules `modprobe exfat`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22412
base-commit: 1e835f23def71dc9b944f34e9370e873f699b152
