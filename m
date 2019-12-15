From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [19.09] ansible fixes for CVE-2019-10156 CVE-2019-10206 CVE-2019-14846 CVE-2019-14856 CVE-2019-14858 CVE-2019-14864
Date: Sun, 15 Dec 2019 20:38:54 +0000
Message-ID: <75716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75716
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This addresses the following issues in our Ansible packages:

CVE-2019-10156
CVE-2019-10206
CVE-2019-14846
CVE-2019-14856
CVE-2019-14858
CVE-2019-14864

Changelogs:
 - https://github.com/ansible/ansible/blob/9bdb89f740a87bcf760424577ce18a8f68d7a741/changelogs/CHANGELOG-v2.6.rst
 - https://github.com/ansible/ansible/blob/24220a618a6d5cd3b5c99f8c7f7771661ed08d33/changelogs/CHANGELOG-v2.8.rst
- https://github.com/ansible/ansible/blob/0623dedf2d9c4afc09e5be30d3ef249f9d1ebece/changelogs/CHANGELOG-v2.7.rst#v2-7-15

Backport of  #75715

###### Things done

I only build the packages. No further checks. I do not have any Ansible managed infra anymore...

###### Notify maintainers

cc @joamaki @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75716
base-commit: fbe321e66693c3abd4aef618cc92beff959d3c8b
