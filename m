From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 39 (master)
Date: Mon, 16 Apr 2018 10:28:56 +0000
Message-ID: <38993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38993
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanned nixos/release-combined.nix @ 911a6da. Filtered out previously reported CVEs. May contain false positives.

This is a fresh start - CVEs filtered out for 18.03 are included here. Please look especially for those packages that had no upstream fix a while ago. 

### bazaar-2.7.0 ([search](https://search.nix.gsc.io/?q=bazaar&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bazaar+in%3Apath&type=Code))
 - [x] [CVE-2017-14176](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14176)

### binutils-2.30 ([search](https://search.nix.gsc.io/?q=binutils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=binutils+in%3Apath&type=Code))
 - [ ] [CVE-2018-6543](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6543)
 - [ ] [CVE-2018-6759](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6759)
 - [ ] [CVE-2018-6872](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6872)
 - [ ] [CVE-2018-7208](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7208)
 - [ ] [CVE-2018-7568](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7568)
 - [ ] [CVE-2018-7569](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7569)
 - [ ] [CVE-2018-7570](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7570)
 - [ ] [CVE-2018-7642](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7642)
 - [ ] [CVE-2018-7643](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7643)

@Ericson2314 

### coreutils-8.29 ([search](https://search.nix.gsc.io/?q=coreutils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=coreutils+in%3Apath&type=Code))
 - [x] [CVE-2017-18018](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-18018)

@edolstra 

### cyrus-sasl-2.1.26 ([search](https://search.nix.gsc.io/?q=cyrus-sasl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cyrus-sasl+in%3Apath&type=Code))
 - [x] [CVE-2013-4122](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2013-4122)

### exiv2-0.26 ([search](https://search.nix.gsc.io/?q=exiv2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=exiv2+in%3Apath&type=Code))
 - [ ] [CVE-2017-1000126](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-1000126)
 - [ ] [CVE-2017-1000127](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-1000127)
 - [ ] [CVE-2017-1000128](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-1000128)
 - [ ] [CVE-2017-11336](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11336)
 - [ ] [CVE-2017-11337](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11337)
 - [ ] [CVE-2017-11338](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11338)
 - [ ] [CVE-2017-11339](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11339)
 - [ ] [CVE-2017-11340](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11340)
 - [ ] [CVE-2017-11553](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11553)
 - [ ] [CVE-2017-11591](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11591)
 - [ ] [CVE-2017-11592](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11592)
 - [ ] [CVE-2017-11683](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11683)
 - [ ] [CVE-2017-12955](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12955)
 - [ ] [CVE-2017-12956](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12956)
 - [ ] [CVE-2017-12957](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-12957)
 - [ ] [CVE-2017-17669](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17669)
 - [ ] [CVE-2017-18005](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-18005)
 - [ ] [CVE-2018-4868](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-4868)
 - [ ] [CVE-2018-5772](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-5772)

### ffmpeg-3.4.2 ([search](https://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code))
 - [x] [CVE-2018-6912](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6912)
 - [x] [CVE-2018-7557](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7557)

@codyopel @Fuuzetsu 

### gstreamer-0.10.36 ([search](https://search.nix.gsc.io/?q=gstreamer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gstreamer+in%3Apath&type=Code))
 - [ ] [CVE-2016-9447](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-9447)

### jasper-2.0.14 ([search](https://search.nix.gsc.io/?q=jasper&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jasper+in%3Apath&type=Code))
 - [x] [CVE-2018-9055](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-9055)

@pSub 

### jquery-ui-1.11.4 ([search](https://search.nix.gsc.io/?q=jquery-ui&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jquery-ui+in%3Apath&type=Code))
 - [ ] [CVE-2016-7103](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-7103)

### libarchive-3.3.2 ([search](https://search.nix.gsc.io/?q=libarchive&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libarchive+in%3Apath&type=Code))
 - [ ] [CVE-2017-14501](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14501)
 - [ ] [CVE-2017-14503](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14503)

@jamescun 

### libcroco-0.6.12 ([search](https://search.nix.gsc.io/?q=libcroco&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libcroco+in%3Apath&type=Code))
 - [ ] [CVE-2017-8834](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8834)
 - [ ] [CVE-2017-8871](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8871)

### libgcrypt-1.8.2 ([search](https://search.nix.gsc.io/?q=libgcrypt&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgcrypt+in%3Apath&type=Code))
 - [ ] [CVE-2018-6829](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6829)

@wkennington @vrthra 

### libid3tag-0.15.1b ([search](https://search.nix.gsc.io/?q=libid3tag&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libid3tag+in%3Apath&type=Code))
 - [ ] [CVE-2017-11550](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11550)
 - [ ] [CVE-2017-11551](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11551)

@Fuuzetsu 

### libimobiledevice-1.2.0 ([search](https://search.nix.gsc.io/?q=libimobiledevice&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libimobiledevice+in%3Apath&type=Code))
 - [x] [CVE-2016-5104](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-5104)

### libmad-0.15.1b ([search](https://search.nix.gsc.io/?q=libmad&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libmad+in%3Apath&type=Code))
 - [ ] [CVE-2018-7263](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7263)

@lovek323 

### libsndfile-1.0.28 ([search](https://search.nix.gsc.io/?q=libsndfile&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libsndfile+in%3Apath&type=Code))
 - [ ] [CVE-2017-14245](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14245)
 - [ ] [CVE-2017-14246](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14246)

@lovek323 

### libtiff-4.0.9 ([search](https://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))
 - [ ] [CVE-2017-17095](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17095)
 - [ ] [CVE-2018-5784](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-5784)
 - [ ] [CVE-2018-7456](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7456)
 - [ ] [CVE-2018-8905](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-8905)

### libusbmuxd-1.0.10 ([search](https://search.nix.gsc.io/?q=libusbmuxd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libusbmuxd+in%3Apath&type=Code))
 - [x] [CVE-2016-5104](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-5104)

### net-snmp-5.7.3 ([search](https://search.nix.gsc.io/?q=net-snmp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=net-snmp+in%3Apath&type=Code))
 - [ ] [CVE-2014-2285](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2014-2285)

@wkennington 

### openjpeg-2.3.0 ([search](https://search.nix.gsc.io/?q=openjpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg+in%3Apath&type=Code))
 - [ ] [CVE-2017-17479](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17479)
 - [x] [CVE-2017-17480](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17480)
 - [ ] [CVE-2018-5727](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-5727)
 - [ ] [CVE-2018-5785](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-5785)
 - [ ] [CVE-2018-6616](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6616)
 - [x] [CVE-2018-7648](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7648)

@codyopel 

### openldap-2.4.45 ([search](https://search.nix.gsc.io/?q=openldap&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openldap+in%3Apath&type=Code))
 - [ ] [CVE-2017-14159](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-14159)
 - [ ] [CVE-2017-17740](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-17740)

@lovek323 

### openvpn-2.4.5 ([search](https://search.nix.gsc.io/?q=openvpn&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openvpn+in%3Apath&type=Code))
 - [ ] [CVE-2018-7544](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7544)

@viric 

### patch-2.7.6 ([search](https://search.nix.gsc.io/?q=patch&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=patch+in%3Apath&type=Code))
 - [x] [CVE-2018-6951](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6951)
 - [x] [CVE-2018-6952](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-6952)

### pcre-8.41 ([search](https://search.nix.gsc.io/?q=pcre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pcre+in%3Apath&type=Code))
 - [ ] [CVE-2017-11164](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11164)

### python-2.7.14 ([search](https://search.nix.gsc.io/?q=python&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python+in%3Apath&type=Code))
 - [x] [CVE-2018-1000030](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-1000030)

@FRidh 

### rsync-3.1.3 ([search](https://search.nix.gsc.io/?q=rsync&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rsync+in%3Apath&type=Code))
 - [x] [CVE-2017-16548](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-16548)

### shadow-4.5 ([search](https://search.nix.gsc.io/?q=shadow&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=shadow+in%3Apath&type=Code))
 - [ ] [CVE-2018-7169](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7169)

### sharutils-4.15.2 ([search](https://search.nix.gsc.io/?q=sharutils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sharutils+in%3Apath&type=Code))
 - [ ] [CVE-2018-1000097](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-1000097)

@ndowens 

### sqlite-3.22.0 ([search](https://search.nix.gsc.io/?q=sqlite&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sqlite+in%3Apath&type=Code))
 - [x] [CVE-2018-8740](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-8740)

@np 

### util-linux-2.31.1 ([search](https://search.nix.gsc.io/?q=util-linux&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=util-linux+in%3Apath&type=Code))
 - [x] [CVE-2018-7738](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2018-7738)

### wildmidi-0.4.2 ([search](https://search.nix.gsc.io/?q=wildmidi&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wildmidi+in%3Apath&type=Code))
 - [x] [CVE-2017-11661](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11661)
 - [x] [CVE-2017-11662](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11662)
 - [x] [CVE-2017-11663](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11663)
 - [x] [CVE-2017-11664](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11664)

@bjornfor 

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

@MarcWeber @wkennington 

Cc: @joepie91, @phanimahesh, @the-kenny, @7c6f434c, @k0001, @peterhoeg, @nh2, @LnL7, @grahamc, @adisbladis, @fpletz

Contact @ckauhaus for any questions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38993
