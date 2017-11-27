From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 29
Date: Mon, 27 Nov 2017 17:42:20 +0000
Message-ID: <32117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32117
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obtained via `vulnix -j $(nix-instantiate -I nixpkgs=. nixos/release-small.nix)` on 2f1a818. Cleaned up manually for CVEs already present in #30959. May contain false positives.

### libid3tag-0.15.1b ([search](https://search.nix.gsc.io/?q=libid3tag&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libid3tag+in%3Apath&type=Code))
 - [x] [CVE-2017-11550](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11550)
 - [ ] [CVE-2017-11551](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11551) (no patch available)

### pcre-8.41 ([search](https://search.nix.gsc.io/?q=pcre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pcre+in%3Apath&type=Code))
 - [x] [CVE-2017-11164](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11164) (invalid)

### pcre2-10.23 ([search](https://search.nix.gsc.io/?q=pcre2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pcre2+in%3Apath&type=Code))
 - [x] [CVE-2017-8786](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8786)

### rpcbind-0.2.4 ([search](https://search.nix.gsc.io/?q=rpcbind&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rpcbind+in%3Apath&type=Code))
 - [x] [CVE-2017-8779](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-8779)

### rsync-3.1.2 ([search](https://search.nix.gsc.io/?q=rsync&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rsync+in%3Apath&type=Code))
 - [x] [CVE-2017-15994](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15994)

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32117
