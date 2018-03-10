From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clean up branches
Date: Sat, 10 Mar 2018 13:41:46 +0000
Message-ID: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some branches of this repository can probably get removed. Please check if the started work is worth to keep or already outdated.

- [ ] 0.5-stable (last activity in 2004) @edolstra 
- [ ] freebsd-losser (last activity in 2003) @edolstra 
- [ ] kmod-lib-modules (last activity in 2012) @urkud
- [ ] logistics (last activity in 2003) @edolstra 
- [x] meteor (changes already in master https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/meteor/default.nix) @cstrahan
- [ ] mkMap ((last activity in 2014) @shlevy 
- [ ] nix-upgrade (PR closed, different solution merged in https://github.com/NixOS/nixpkgs/pull/24017) @domenkozar 
- [x] purity-test (last activity in 2008) @edolstra 
- [ ] release-* (do we want to keep them forever?)
- [x] revert-14975-pythonblas (PR merged https://github.com/NixOS/nixpkgs/pull/14978) @FRidh @grahamc why restored branch?
- [x] revert-30286-patch-2 (PR merged https://github.com/NixOS/nixpkgs/pull/30385) @Profpatsch 
- [x] revert-34178-fix/clang-python3 (PR merged https://github.com/NixOS/nixpkgs/pull/34193) @copumpkin
- [ ] security-updates (still needed) @nbp
- [x] staging-17.03 (merged into release-17.03) @edolstra 
- [ ] staging.patchShebangs (PR closed https://github.com/NixOS/nixpkgs/pull/19254) @domenkozar
- [ ] syscall-tracing (last activity in 2011) @edolstra 
- [x] unity (no activity since 2012, meanwhile Canonical  announced they stop working on Unity) @aszlig 
- [ ] x86_64-darwin (last activity in 2009) @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36755
