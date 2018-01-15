From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shibboleth-se/opensaml: open security issues
Date: Mon, 15 Jan 2018 01:02:01 +0000
Message-ID: <33875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33875
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are at least two open security issues (CVE-2017-16852,CVE-2017-16853) which affect shibboleth-se and opensaml.

The details can be obtained from the upstream annoucement:
https://shibboleth.net/community/advisories/secadv_20171115.txt

There are new releases & patches available that fix those open issues.

Either updating or marking those packages as broken/insecure seems sensible to me.

CC current maintainers:  @jammerful

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33875
