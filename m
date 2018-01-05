From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 31
Date: Fri, 05 Jan 2018 17:53:48 +0000
Message-ID: <33470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33470
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanned nixos/release-combined.nix @ f59a0f7. Filtered out previously reported CVEs. May contain false positives.

### exiv2-0.26 ([search](https://search.nix.gsc.io/?q=exiv2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=exiv2+in%3Apath&type=Code))
 - [ ] [CVE-2017-17669](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17669) _no upstream patch yet_

### gedit-3.22.1 ([search](https://search.nix.gsc.io/?q=gedit&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gedit+in%3Apath&type=Code))
 - [ ] [CVE-2017-14108](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14108) _low impact_

### imagemagick-6.9.9-26 ([search](https://search.nix.gsc.io/?q=imagemagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=imagemagick+in%3Apath&type=Code))
 - [x] [CVE-2017-17504](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17504) #33324 

### openjpeg-2.3.0 ([search](https://search.nix.gsc.io/?q=openjpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg+in%3Apath&type=Code))
 - [ ] [CVE-2017-17479](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17479) _no upstream patch_
 - [ ] [CVE-2017-17480](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17480) _no upstream patch_

### openssl-1.1.0g ([search](https://search.nix.gsc.io/?q=openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssl+in%3Apath&type=Code))
 - [x] [CVE-2017-3738](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-3738)  #33544

### postgresql-9.6.5 ([search](https://search.nix.gsc.io/?q=postgresql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=postgresql+in%3Apath&type=Code))
 - [x] [CVE-2017-12172](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12172) #33300 

### rsync-3.1.2 ([search](https://search.nix.gsc.io/?q=rsync&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rsync+in%3Apath&type=Code))
 - [x] [CVE-2017-17433](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17433) 5e85657ba
 - [x] [CVE-2017-17434](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17434) 5e85657ba

### taglib-1.11.1 ([search](https://search.nix.gsc.io/?q=taglib&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=taglib+in%3Apath&type=Code))
 - [x] [CVE-2017-12678](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12678) 2e00e2b27

### linux-4.9.73 (added manually for Meltdown)
- [x] [CVE-2017-5753](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-5753) #33414

Cc:  @NixOS/security-notifications, @joepie91, @phanimahesh, @the-kenny, @7c6f434c, @k0001, @peterhoeg, @nh2, @LnL7

Contact @ckauhaus for any questions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33470
