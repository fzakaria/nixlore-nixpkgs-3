From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] README.md: Remove Travis build status + use HTTPS
Date: Wed, 22 Nov 2017 18:58:14 +0000
Message-ID: <31945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31945
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine, just wanted to make sure I didn't miss anything :smile:.

## Motivation for this change

### README: Use HTTPS for all hyperlinks
    
They redirect to HTTPS anyway. This also contains some minor content
changes.

### Remove the Travis build status image from the README
    
This information isn't useful anymore since we disabled all Travis CI
builds in 44917c46b1c398997a2e0786903000d44b6ab668.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31945
base-commit: 6804ea9288e81998ab4f30f4660c215132651bb5
