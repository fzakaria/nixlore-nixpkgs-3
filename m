From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support SSSD
Date: Wed, 02 Dec 2015 17:23:17 +0000
Message-ID: <11407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11407
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package for the [System Security Services Daemon (SSSD)](https://fedorahosted.org/sssd/). Replace `nslcd` usage with this for the `users.ldap.daemon` NixOS options.

SSSD seems to be the more widely used and accepted option, now, with RHEL recommending it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11407
