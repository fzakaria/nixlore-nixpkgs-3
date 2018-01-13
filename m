From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerabilty Roundup 32
Date: Sat, 13 Jan 2018 08:45:57 +0000
Message-ID: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanned nixos/release-combined.nix @ d982c61. May contain false positives.

### ffmpeg-3.4.1 ([search](https://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code))
 - [x] [CVE-2017-17555](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17555) (actually bug in `aubio`, no patch)

### gstreamer-0.10.36 ([search](https://search.nix.gsc.io/?q=gstreamer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gstreamer+in%3Apath&type=Code))
 - [x] [CVE-2016-9447](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-9447)

### imagemagick-6.9.9-28 ([search](https://search.nix.gsc.io/?q=imagemagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=imagemagick+in%3Apath&type=Code))
 - [x] [CVE-2017-17504](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17504) 

### libarchive-3.3.2 ([search](https://search.nix.gsc.io/?q=libarchive&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libarchive+in%3Apath&type=Code))
 - [ ] [CVE-2017-14501](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14501)
 - [ ] [CVE-2017-14503](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14503)

### libcroco-0.6.12 ([search](https://search.nix.gsc.io/?q=libcroco&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libcroco+in%3Apath&type=Code))
 - [ ] [CVE-2017-8834](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8834) ([no patch](https://bugzilla.gnome.org/show_bug.cgi?id=782647))
 - [ ] [CVE-2017-8871](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8871) ([no patch](https://bugzilla.gnome.org/show_bug.cgi?id=782649))

### libid3tag-0.15.1b ([search](https://search.nix.gsc.io/?q=libid3tag&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libid3tag+in%3Apath&type=Code))
 - [x] [CVE-2017-11550](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11550) (https://github.com/NixOS/nixpkgs/issues/32117#issuecomment-347291374)
 - [x] [CVE-2017-11551](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11551) (also addressed by debian patches)

### libsndfile-1.0.28 ([search](https://search.nix.gsc.io/?q=libsndfile&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libsndfile+in%3Apath&type=Code))
 - [ ] [CVE-2017-14245](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14245)
 - [ ] [CVE-2017-14246](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14246)

### libtiff-4.0.8 ([search](https://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))
 - [ ] [CVE-2017-10688](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-10688)
 - [ ] [CVE-2017-11335](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11335)
 - [ ] [CVE-2017-11613](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11613)
 - [ ] [CVE-2017-12944](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12944)
 - [ ] [CVE-2017-13726](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13726)
 - [ ] [CVE-2017-13727](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13727)
 - [ ] [CVE-2017-17973](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17973)
 - [ ] [CVE-2017-9935](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9935)
 - [ ] [CVE-2017-9936](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9936)
 - [ ] [CVE-2017-9937](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9937)

### libvorbis-1.3.5 ([search](https://search.nix.gsc.io/?q=libvorbis&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libvorbis+in%3Apath&type=Code))
 - [ ] [CVE-2017-11333](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11333) (https://gitlab.xiph.org/xiph/vorbis/issues/2332)

### openldap-2.4.45 ([search](https://search.nix.gsc.io/?q=openldap&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openldap+in%3Apath&type=Code))
 - [x] [CVE-2017-14159](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14159)
 - [ ] [CVE-2017-17740](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17740)

### pcre-8.41 ([search](https://search.nix.gsc.io/?q=pcre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pcre+in%3Apath&type=Code))
 - [x] [CVE-2017-11164](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11164)

### rsync-3.1.2 ([search](https://search.nix.gsc.io/?q=rsync&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rsync+in%3Apath&type=Code))
 - [x] [CVE-2017-15994](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15994)
 - [x] [CVE-2017-16548](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-16548)

### systemd-234 ([search](https://search.nix.gsc.io/?q=systemd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=systemd+in%3Apath&type=Code))
 - [x] [CVE-2017-15908](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15908)

### wpa_supplicant-2.6 ([search](https://search.nix.gsc.io/?q=wpa_supplicant&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wpa_supplicant+in%3Apath&type=Code))
 - [x] [CVE-2017-13077](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13077)
 - [x] [CVE-2017-13078](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13078)
 - [x] [CVE-2017-13079](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13079)
 - [x] [CVE-2017-13080](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13080)
 - [x] [CVE-2017-13081](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13081)
 - [x] [CVE-2017-13082](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13082)
 - [x] [CVE-2017-13084](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13084)
 - [x] [CVE-2017-13086](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13086)
 - [x] [CVE-2017-13087](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13087)
 - [x] [CVE-2017-13088](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13088)

Cc:  @NixOS/security-notifications, @joepie91, @phanimahesh, @the-kenny, @7c6f434c, @k0001, @peterhoeg, @nh2, @LnL7

Contact @ckauhaus for any questions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33826
