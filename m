From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium: Please bump - 9 vulnerabilities are present
Date: Fri, 29 Jan 2016 05:24:27 +0000
Message-ID: <12661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12661
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://lwn.net/Articles/673928/ Chromium needs a bump due to CVE-2016-1612 CVE-2016-1613 CVE-2016-1614 CVE-2016-1615 CVE-2016-1616 CVE-2016-1617 CVE-2016-1618 CVE-2016-1619 CVE-2016-1620.
The minimum stable version containing the fixes is 48.0.2564.82.
We are currently on :
47.0.2526.106
according to https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/source/sources.nix

If some one can do it please chime in. Otherwise I will try to push a commit with a bump in about 24hrs.
Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12661
