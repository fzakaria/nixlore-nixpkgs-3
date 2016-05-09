From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: selenium server cant start crome using its driver
Date: Mon, 09 May 2016 09:35:17 +0000
Message-ID: <15316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15316
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

trying to use my nix box nix as selenium server
### Steps to reproduce
- install the selenium standalone server
- start it
- request a browser a different computer using remote driver without 
  nix patches
- watch it not find the browser
  ## Technical details
- System: 16.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15316
