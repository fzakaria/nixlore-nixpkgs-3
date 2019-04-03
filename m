From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttpd: CVE-2019-0211
Date: Wed, 03 Apr 2019 21:22:36 +0000
Message-ID: <58947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58947
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://httpd.apache.org/security/vulnerabilities_24.html#CVE-2019-0211
18.09 needs to be updated to 2.4.39 as it runs 2.4.35.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58947
