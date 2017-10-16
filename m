From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bb: init at 1.3rc1
Date: Mon, 16 Oct 2017 09:18:07 +0000
Message-ID: <30464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30464
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
No system installation is complete without running bb.

###### Things done
- [x] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s)
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Issues
- When music is on the output freezes but the music keep playing
  (probably mikmod's faul. Reports: [1](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=123150) [2](https://bugs.launchpad.net/ubuntu/+source/bb/+bug/212401))
- Near the end of the demo bb segfaults

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30464
base-commit: e55b99e840e713f840f4a6989211913707838708
