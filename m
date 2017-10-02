From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq: 2.77->2.78
Date: Mon, 02 Oct 2017 22:29:30 +0000
Message-ID: <30040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30040
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this version multiple vulnerabilities were fixed.

CVE-2017-14491, CVE-2017-14492, CVE-2017-14493, CVE-2017-14494,
CVE-2017-14495, CVE-2017-14496 and CVE-2017-13704

For details see:
https://security.googleblog.com/2017/10/behind-masq-yet-more-dns-and-dhcp.html

###### Motivation for this change

A new version with multiple security fixes.

###### Things done

I haven't tested the change. I've only built it on a fairly outdated NixOS version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30040
base-commit: 2066cb0b029cc38810ea73cc16918815884c1b31
