From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana LDAP & OAuth login vulnerability CVE-2018-558213
Date: Wed, 29 Aug 2018 13:21:20 +0000
Message-ID: <45749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45749
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Grafana versions between 2.0 through 5.2.2 are vulnerable if configured with LDAP or OAuth.

The vulnerability is fixed in 5.2.3 and 4.6.4

The upgrade to 5.2.3 is already on master thanks to #45486 . This should probably be backported to nixos-18.03.

As of 2018-08-29 13:20 UTC the version in release-18.03 is still 5.1.4

## Technical details

https://community.grafana.com/t/grafana-5-2-3-and-4-6-4-security-update/10050

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45749
